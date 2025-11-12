# RoleResource

Resource and resource permission for user roles

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**path** | **str** | Path name of the role resource | [optional] 
**view_permission** | **bool** | Role has view permission for this resource | [optional] [default to False]
**edit_permission** | **bool** | Role has edit permission for this resource | [optional] [default to False]
**manage_permission** | **bool** | Role has manage permission for this resource | [optional] [default to False]

## Example

```python
from eliona.api_client3.models.role_resource import RoleResource

# TODO update the JSON string below
json = "{}"
# create an instance of RoleResource from a JSON string
role_resource_instance = RoleResource.from_json(json)
# print the JSON string representation of the object
print(RoleResource.to_json())

# convert the object into a dict
role_resource_dict = role_resource_instance.to_dict()
# create an instance of RoleResource from a dict
role_resource_from_dict = RoleResource.from_dict(role_resource_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


