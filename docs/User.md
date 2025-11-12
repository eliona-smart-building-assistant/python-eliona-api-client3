# User

An user

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The internal ID of user | [optional] [readonly] 
**email** | **str** | Address of the user | 
**role_name** | **str** | The name of the user&#39;s role | 
**firstname** | **str** | The user&#39;s firstname | [optional] 
**lastname** | **str** | The user&#39;s lastname | [optional] 
**password** | **str** | The users initial password | [optional] 

## Example

```python
from eliona.api_client3.models.user import User

# TODO update the JSON string below
json = "{}"
# create an instance of User from a JSON string
user_instance = User.from_json(json)
# print the JSON string representation of the object
print(User.to_json())

# convert the object into a dict
user_dict = user_instance.to_dict()
# create an instance of User from a dict
user_from_dict = User.from_dict(user_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


