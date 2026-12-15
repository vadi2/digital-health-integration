### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a report by server id**

```
GET [base]/InventoryReport/[id]
```

**Search**

```
GET [base]/InventoryReport?identifier=[system]|[value]
GET [base]/InventoryReport?item=http://snomed.info/sct|431069006&status=active
GET [base]/InventoryReport?item-reference=InventoryItem/[id]
```

**Create a report**

```
POST [base]/InventoryReport
```

**Update a report**

```
PUT [base]/InventoryReport/[id]
If-Match: W/"2"
```

Use the version received from the server in `If-Match` when updating.

InventoryReport is not yet listed in the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters.

### Related

- [Blood Service](blood-service.html#stock)
- [Blood group and Rh factor](ValueSet-blood-group-rh-vs.html), [product type](https://dhp.uz/fhir/core/en/ValueSet-blood-product-type-snomed-vs.html), and [units](https://dhp.uz/fhir/core/en/ValueSet-inventory-unit-vs.html)
