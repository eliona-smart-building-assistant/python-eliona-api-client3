# eliona.api_client3.ElionaApi

All URIs are relative to *https://name.eliona.io/v2*

Method | HTTP request | Description
------------- | ------------- | -------------
[**delete_tenant**](ElionaApi.md#delete_tenant) | **DELETE** /tenants | Delete the current tenant
[**get_api_keys**](ElionaApi.md#get_api_keys) | **GET** /api-keys | Information about API keys
[**put_tenant**](ElionaApi.md#put_tenant) | **PUT** /tenants | Setup or update a tenant


# **delete_tenant**
> delete_tenant()

Delete the current tenant

Deletes the current tenant

### Example

* Api Key Authentication (ApiKeyAuth):
* Bearer (JWT) Authentication (BearerAuth):

```python
import eliona.api_client3
from eliona.api_client3.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://name.eliona.io/v2
# See configuration.py for a list of all supported configuration parameters.
configuration = eliona.api_client3.Configuration(
    host = "https://name.eliona.io/v2"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyAuth
configuration.api_key['ApiKeyAuth'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyAuth'] = 'Bearer'

# Configure Bearer authorization (JWT): BearerAuth
configuration = eliona.api_client3.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with eliona.api_client3.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = eliona.api_client3.ElionaApi(api_client)

    try:
        # Delete the current tenant
        api_instance.delete_tenant()
    except Exception as e:
        print("Exception when calling ElionaApi->delete_tenant: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**204** | Successfully deleted the tenant |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_api_keys**
> List[ApiKey] get_api_keys(offset=offset, size=size)

Information about API keys

Gets a list of API keys

### Example

* Api Key Authentication (ApiKeyAuth):
* Bearer (JWT) Authentication (BearerAuth):

```python
import eliona.api_client3
from eliona.api_client3.models.api_key import ApiKey
from eliona.api_client3.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://name.eliona.io/v2
# See configuration.py for a list of all supported configuration parameters.
configuration = eliona.api_client3.Configuration(
    host = "https://name.eliona.io/v2"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: ApiKeyAuth
configuration.api_key['ApiKeyAuth'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['ApiKeyAuth'] = 'Bearer'

# Configure Bearer authorization (JWT): BearerAuth
configuration = eliona.api_client3.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with eliona.api_client3.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = eliona.api_client3.ElionaApi(api_client)
    offset = 3 # int | Specifies the starting point for pagination by indicating the number of items to skip.  (optional)
    size = 10 # int | Specifies the number of items per page for pagination.  (optional)

    try:
        # Information about API keys
        api_response = api_instance.get_api_keys(offset=offset, size=size)
        print("The response of ElionaApi->get_api_keys:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ElionaApi->get_api_keys: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **offset** | **int**| Specifies the starting point for pagination by indicating the number of items to skip.  | [optional] 
 **size** | **int**| Specifies the number of items per page for pagination.  | [optional] 

### Return type

[**List[ApiKey]**](ApiKey.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/x-ndjson

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successfully returned the list of API keys |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **put_tenant**
> Tenant put_tenant(signature_input, content_digest, tenant)

Setup or update a tenant

Create or update a tenant

### Example

* Api Key Authentication (HttpSig):

```python
import eliona.api_client3
from eliona.api_client3.models.tenant import Tenant
from eliona.api_client3.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to https://name.eliona.io/v2
# See configuration.py for a list of all supported configuration parameters.
configuration = eliona.api_client3.Configuration(
    host = "https://name.eliona.io/v2"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure API key authorization: HttpSig
configuration.api_key['HttpSig'] = os.environ["API_KEY"]

# Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
# configuration.api_key_prefix['HttpSig'] = 'Bearer'

# Enter a context with an instance of the API client
with eliona.api_client3.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = eliona.api_client3.ElionaApi(api_client)
    signature_input = 'sig1=(\"@method\" \"@path\" \"content-digest\");created=1618884473;keyid=\"client-key-1\"' # str | Defines what was signed (e.g. method, path, `content-digest`) and metadata like creation time and key ID; must match the `Signature`.
    content_digest = 'sha-256=:47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=:' # str | Hash of the request body; server recomputes and compares. Must be included in `Signature-Input`.
    tenant = eliona.api_client3.Tenant() # Tenant | 

    try:
        # Setup or update a tenant
        api_response = api_instance.put_tenant(signature_input, content_digest, tenant)
        print("The response of ElionaApi->put_tenant:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ElionaApi->put_tenant: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **signature_input** | **str**| Defines what was signed (e.g. method, path, &#x60;content-digest&#x60;) and metadata like creation time and key ID; must match the &#x60;Signature&#x60;. | 
 **content_digest** | **str**| Hash of the request body; server recomputes and compares. Must be included in &#x60;Signature-Input&#x60;. | 
 **tenant** | [**Tenant**](Tenant.md)|  | 

### Return type

[**Tenant**](Tenant.md)

### Authorization

[HttpSig](../README.md#HttpSig)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successfully created a new or updated an existing tenant |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

