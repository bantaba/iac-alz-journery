locals {
  role_def_ids = {
    "Contributor"               = "b24988ac-6180-42a0-ab88-20f7382dd24c"
    "Reader"                    = "acdd72a7-3385-48ef-bd42-f606fba81ae7"
    "User Access Administrator" = "18d7d88d-d35e-4fb5-a5c3-7773c20a72d9"

    "Key Vault Administrator"    = "00482a5a-887f-4fb3-b363-3b7fe8e74483"
    "Key Vault Secrets User"     = "4633458b-17de-408a-b874-0445c86b69e6"
    "Key Vault Secrets Officer"  = "b86a8fe4-44ce-4948-aee5-eccb2c155cd7"
    "Key Vault Crypto User"      = "12338af0-0e69-4776-bea7-57ae8d297424"
    "Key Vault Crypto Officer"   = "14b46e9e-c2b7-41b4-b07b-48a6ebf60603"
    "Key Vault Certificate User" = "db79e9a7-68ee-4b58-9aeb-b90e7c24fcba"

    "Storage Blob Data Owner"       = "b7e6dc6d-f1e8-4753-8033-0f276bb0955b"
    "Storage Blob Data Contributor" = "ba92f5b4-2d11-453d-a403-e96b0029c9fe"
    "Storage Blob Data Reader"      = "2a2b9908-6ea1-4ae2-8e65-a410df84e7d1"

    "Virtual Machine Contributor" = "9980e02c-c2be-4d73-94e8-173b1dc7cf3c"
    "Network Contributor"         = "4d97b98b-1d4f-4787-a291-c67834d212e7"

    "Security Admin"  = "fb1c8493-542b-48eb-b624-b4c8fea62acd"
    "Security Reader" = "39bc4728-0917-49c7-9d2c-d95423bc2eb4"
  }
}
