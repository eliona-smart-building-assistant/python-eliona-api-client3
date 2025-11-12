# Tenant

A tenant

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The ID of the tenant | [optional] 
**name** | **str** | The name of the tenant (unique) | 
**title** | **str** | The display name of the tenant | [optional] 
**api_keys** | [**List[ApiKey]**](ApiKey.md) | A list of defines API Keys | [optional] [readonly] 

## Example

```python
from eliona.api_client3.models.tenant import Tenant

# TODO update the JSON string below
json = "{}"
# create an instance of Tenant from a JSON string
tenant_instance = Tenant.from_json(json)
# print the JSON string representation of the object
print(Tenant.to_json())

# convert the object into a dict
tenant_dict = tenant_instance.to_dict()
# create an instance of Tenant from a dict
tenant_from_dict = Tenant.from_dict(tenant_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


