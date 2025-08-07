from fastmcp import FastMCP
import requests
import json
import os
import glob
from bs4 import BeautifulSoup
from typing import Dict, List, TypedDict


class EndpointInfo(TypedDict):
    path: str
    summary: str
    description: str


mcp = FastMCP("Demo 🚀")


@mcp.tool()
def add(a: int, b: int) -> int:
    """Add two numbers"""
    return a + b


@mcp.tool()
def fetch_flutter_package_readme(package_name: str) -> str:
    """Fetch the README content for a Flutter package from pub.dev"""
    try:
        package_url = f"https://pub.dev/packages/{package_name}"
        response = requests.get(package_url)

        if response.status_code != 200:
            return f"Error: Package '{package_name}' not found on pub.dev"

        soup = BeautifulSoup(response.content, "html.parser")

        readme_section = soup.find(
            "section",
            class_="tab-content detail-tab-readme-content -active markdown-body",
        )
        version_section = soup.find("h1", class_="title pub-monochrome-icon-hoverable")

        if readme_section:
            if version_section:
                version_parts = version_section.get_text(separator="#")
                version = (
                    version_parts.split("#")[0].strip()
                    if version_parts
                    else "Unknown Version"
                )

                readme_content = f"Version: {version}\n\n" + readme_section.get_text(
                    strip=True
                )

                return readme_content

            readme_content = readme_section.get_text(strip=True)
            return readme_content
        else:
            return f"Error: README section not found for package '{package_name}'"

    except requests.RequestException as e:
        return f"Error fetching package data: {str(e)}"
    except Exception as e:
        return f"Error parsing README content: {str(e)}"


@mcp.tool()
def open_api_descriptions() -> Dict[str, List[EndpointInfo]]:
    """Reads defined in project open api files, returns a list of endpoint information with path, summary, and description"""

    # Get the Flutter project root directory (go up two levels from tools/package_setup)
    current_dir = os.path.dirname(os.path.abspath(__file__))
    flutter_root = os.path.dirname(os.path.dirname(current_dir))

    # Find all JSON files in the Flutter project root
    json_pattern = os.path.join(flutter_root, "**", "*.json")
    json_files = glob.glob(json_pattern, recursive=True)

    # Also search in hidden directories explicitly (like .github)
    hidden_pattern = os.path.join(flutter_root, ".*", "**", "*.json")
    hidden_files = glob.glob(hidden_pattern, recursive=True)

    # Combine both lists and remove duplicates
    all_json_files = list(set(json_files + hidden_files))

    result = {}

    for file_path in all_json_files:
        try:
            with open(file_path, "r", encoding="utf-8") as f:
                data = json.load(f)

            # Extract filename without extension for the key
            filename = os.path.splitext(os.path.basename(file_path))[0]
            endpoints = []

            # Check if this is an OpenAPI specification file
            if isinstance(data, dict) and "paths" in data:
                # Extract information from OpenAPI endpoints
                paths = data.get("paths", {})
                for path, methods in paths.items():
                    if isinstance(methods, dict):
                        for method, operation in methods.items():
                            if isinstance(operation, dict):
                                # Get summary, description, or use defaults
                                summary = operation.get("summary", "").strip()
                                description = operation.get("description", "").strip()

                                # Only add if at least one field has content
                                if summary or description:
                                    endpoint_info: EndpointInfo = {
                                        "path": f"{method.upper()} {path}",
                                        "summary": summary,
                                        "description": description,
                                    }
                                    endpoints.append(endpoint_info)

            # Only add to result if we found endpoints
            if endpoints:
                result[filename] = endpoints

        except (json.JSONDecodeError, IOError, UnicodeDecodeError) as e:
            # Skip files that can't be read or parsed as JSON
            continue

    return result


@mcp.tool()
def get_open_api_object(filename: str, request_path: str) -> Dict:
    """Given a filename and request path, return the OpenAPI object"""

    # Get the Flutter project root directory (go up two levels from tools/package_setup)
    current_dir = os.path.dirname(os.path.abspath(__file__))
    flutter_root = os.path.dirname(os.path.dirname(current_dir))

    # Construct the path to the OpenAPI file
    openapi_file_path = os.path.join(
        flutter_root, ".github", "documents", "open_api", f"{filename}.json"
    )

    try:
        # Check if file exists
        if not os.path.exists(openapi_file_path):
            return {"error": f"OpenAPI file '{filename}.json' not found"}

        # Load the OpenAPI JSON file
        with open(openapi_file_path, "r", encoding="utf-8") as f:
            openapi_data = json.load(f)

        # Parse the request path (format: "GET /path/to/endpoint")
        parts = request_path.split(" ", 1)
        if len(parts) != 2:
            return {
                "error": f"Invalid request path format. Expected 'METHOD /path', got '{request_path}'"
            }

        method, path = parts
        method = method.lower()

        # Navigate to the specific endpoint in the OpenAPI structure
        if "paths" not in openapi_data:
            return {"error": "No 'paths' section found in OpenAPI file"}

        paths = openapi_data.get("paths", {})
        if path not in paths:
            return {"error": f"Path '{path}' not found in OpenAPI file"}

        path_object = paths[path]
        if method not in path_object:
            return {"error": f"Method '{method.upper()}' not found for path '{path}'"}

        # Return the complete operation object
        operation = path_object[method]

        # Enhance the operation object with some metadata
        result = {
            "filename": filename,
            "request_path": request_path,
            "method": method.upper(),
            "path": path,
            "operation": operation,
        }

        return result

    except json.JSONDecodeError as e:
        return {"error": f"Failed to parse JSON file: {str(e)}"}
    except IOError as e:
        return {"error": f"Failed to read file: {str(e)}"}
    except Exception as e:
        return {"error": f"Unexpected error: {str(e)}"}


if __name__ == "__main__":
    mcp.run()
