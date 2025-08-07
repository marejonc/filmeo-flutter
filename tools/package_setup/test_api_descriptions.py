#!/usr/bin/env python3

import json
import os
import glob
from typing import Dict, List, TypedDict

class EndpointInfo(TypedDict):
    path: str
    summary: str
    description: str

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
            with open(file_path, 'r', encoding='utf-8') as f:
                data = json.load(f)
            
            # Extract filename without extension for the key
            filename = os.path.splitext(os.path.basename(file_path))[0]
            endpoints = []
            
            # Check if this is an OpenAPI specification file
            if isinstance(data, dict) and 'paths' in data:
                # Extract information from OpenAPI endpoints
                paths = data.get('paths', {})
                for path, methods in paths.items():
                    if isinstance(methods, dict):
                        for method, operation in methods.items():
                            if isinstance(operation, dict):
                                # Get summary, description, or use defaults
                                summary = operation.get('summary', '').strip()
                                description = operation.get('description', '').strip()
                                
                                # Only add if at least one field has content
                                if summary or description:
                                    endpoint_info: EndpointInfo = {
                                        'path': f"{method.upper()} {path}",
                                        'summary': summary,
                                        'description': description
                                    }
                                    endpoints.append(endpoint_info)
            
            # Only add to result if we found endpoints
            if endpoints:
                result[filename] = endpoints
                
        except (json.JSONDecodeError, IOError, UnicodeDecodeError) as e:
            # Skip files that can't be read or parsed as JSON
            continue
    
    return result

if __name__ == "__main__":
    # Get the Flutter project root directory (go up two levels from tools/package_setup)
    current_dir = os.path.dirname(os.path.abspath(__file__))
    flutter_root = os.path.dirname(os.path.dirname(current_dir))
    
    print(f"Current directory: {current_dir}")
    print(f"Flutter root: {flutter_root}")
    
    # Find all JSON files in the Flutter project root
    json_pattern = os.path.join(flutter_root, "**", "*.json")
    json_files = glob.glob(json_pattern, recursive=True)
    
    # Also check specifically for the OpenAPI files
    openapi_pattern = os.path.join(flutter_root, ".github", "documents", "open_api", "*.json")
    openapi_files = glob.glob(openapi_pattern)
    
    print(f"Found {len(json_files)} JSON files:")
    for file_path in json_files:
        print(f"  {file_path}")
    
    print(f"\nFound {len(openapi_files)} OpenAPI files:")
    for file_path in openapi_files:
        print(f"  {file_path}")
    
    # Test opening one of the OpenAPI files manually
    if openapi_files:
        test_file = openapi_files[0]
        try:
            with open(test_file, 'r', encoding='utf-8') as f:
                data = json.load(f)
            print(f"\nSuccessfully loaded {test_file}")
            print(f"Has 'paths' key: {'paths' in data}")
            if 'paths' in data:
                paths = data['paths']
                print(f"Number of paths: {len(paths)}")
                # Check first few paths for descriptions
                for i, (path, methods) in enumerate(list(paths.items())[:3]):
                    print(f"  Path {i+1}: {path}")
                    for method, operation in methods.items():
                        if isinstance(operation, dict) and 'description' in operation:
                            desc = operation['description'].strip()
                            print(f"    {method}: '{desc}'")
        except Exception as e:
            print(f"Error loading {test_file}: {e}")
    
    result = open_api_descriptions()
    print(f"\nResult:")
    print(json.dumps(result, indent=2))
