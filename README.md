# Capacitor Contacts Plugin

Read, create, update and delete device contacts and groups from your Capacitor app, or open the native contact screens. One API for iOS and Android. `@capgo/capacitor-contacts` is a Capacitor plugin for iOS and Android, usable in Ionic and plain Capacitor apps.

<a href="https://capgo.app/?ref=plugin_contacts"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-contacts" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_contacts">➡️ Get started for free</a></h2>
  <p>14-day free trial</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_contacts) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-contacts` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-contacts to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_contacts) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_contacts)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-contacts/main/assets/github-social-preview.png" alt="Capacitor Contacts plugin for Ionic and Capacitor apps: device address book on iOS and Android" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Read contacts**: `getContacts()`, `getContactById()` and `countContacts()`.
- **Write contacts**: `createContact()`, `updateContactById()` and `deleteContactById()`.
- **Native screens**: `displayContactById()`, `displayCreateContact()` and `displayUpdateContactById()` open the system UI.
- **Groups and accounts**: `getGroups()`, `createGroup()`, `deleteGroupById()` and `getAccounts()`.
- **Pick contacts**: `pickContact()` and `pickContacts()` open the system picker (property-scoped picks on Android without `READ_CONTACTS`).
- **Permissions**: `checkPermissions()`, `requestPermissions()` and `openSettings()`.
- **Platforms**: iOS and Android. iOS uses the Contacts framework, Android uses `ContactsContract`. Not available on web.

## Documentation

Read the full [Capacitor Contacts plugin documentation](https://capgo.app/docs/plugins/contacts/) on the Capgo docs.

## Capacitor version compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-contacts` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-contacts@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install the Capacitor Contacts plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-contacts` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-contacts
npx cap sync
```

## Android

Google Play's Contacts Permissions policy (effective 27 January 2027) allows `READ_CONTACTS` only when the Android Contact Picker cannot cover your core feature, for apps that target Android 17 (API 37) or later.

This plugin does **not** declare `READ_CONTACTS` or `WRITE_CONTACTS`. Add them in your app manifest only if you need them.

**Pick a phone, email, or address without `READ_CONTACTS`:**

```typescript
import { CapacitorContacts, ContactProperty } from '@capgo/capacitor-contacts';

const { contacts } = await CapacitorContacts.pickContacts({
  property: ContactProperty.PhoneNumber,
});

const number = contacts[0]?.phoneNumbers?.[0]?.value;
```

`property` works on every Android version. The picker returns a data-row URI the plugin can read without a permission. The result contains `id`, `displayName`, and the selected property only.

Use `ContactProperty.EmailAddress` or `ContactProperty.PostalAddress` the same way.

**When you still need `READ_CONTACTS`:**

- `pickContacts()` / `pickContact()` without `property` (full contact record)
- `getContacts()`, `getContactById()`, `countContacts()`, `getGroups()`, `getAccounts()`
- Syncing, backing up, or matching the whole address book

Those APIs keep working as before once `READ_CONTACTS` is in the app manifest and granted. Pass `property` only if you want to drop the permission.

If full-address-book access is a core feature, add the permission and file the Play Console declaration before pre-review checks start on 27 October 2026:

```xml
<uses-permission android:name="android.permission.READ_CONTACTS" />
```

`WRITE_CONTACTS` is unchanged by this policy. Add it only if you create or update contacts in code.

Without `READ_CONTACTS`, `pickContacts()` without `property` can still return `id` and `displayName` (and, on Android 17+, picker-granted fields). Use `property` to get a phone, email, or address with no permission on every Android version.

## iOS

`pickContact()` / `pickContacts()` never require a contacts permission. Add `NSContactsUsageDescription` only if you call methods that read or write the address book (`getContacts`, `createContact`, and similar).

## Capacitor Contacts plugin API

<docgen-index>

* [`countContacts()`](#countcontacts)
* [`createContact(...)`](#createcontact)
* [`createGroup(...)`](#creategroup)
* [`deleteContactById(...)`](#deletecontactbyid)
* [`deleteGroupById(...)`](#deletegroupbyid)
* [`displayContactById(...)`](#displaycontactbyid)
* [`displayCreateContact(...)`](#displaycreatecontact)
* [`displayUpdateContactById(...)`](#displayupdatecontactbyid)
* [`getAccounts()`](#getaccounts)
* [`getContactById(...)`](#getcontactbyid)
* [`getContacts(...)`](#getcontacts)
* [`getGroupById(...)`](#getgroupbyid)
* [`getGroups()`](#getgroups)
* [`isAvailable()`](#isavailable)
* [`isSupported()`](#issupported)
* [`openSettings()`](#opensettings)
* [`pickContact(...)`](#pickcontact)
* [`pickContacts(...)`](#pickcontacts)
* [`updateContactById(...)`](#updatecontactbyid)
* [`checkPermissions()`](#checkpermissions)
* [`requestPermissions(...)`](#requestpermissions)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)
* [Enums](#enums)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor Contacts Plugin interface for managing device contacts.

### countContacts()

```typescript
countContacts() => Promise<CountContactsResult>
```

Count the total number of contacts on the device.

**Returns:** <code>Promise&lt;<a href="#countcontactsresult">CountContactsResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### createContact(...)

```typescript
createContact(options: CreateContactOptions) => Promise<CreateContactResult>
```

Create a new contact programmatically.

| Param         | Type                                                                  | Description                         |
| ------------- | --------------------------------------------------------------------- | ----------------------------------- |
| **`options`** | <code><a href="#createcontactoptions">CreateContactOptions</a></code> | - The contact information to create |

**Returns:** <code>Promise&lt;<a href="#createcontactresult">CreateContactResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### createGroup(...)

```typescript
createGroup(options: CreateGroupOptions) => Promise<CreateGroupResult>
```

Create a new contact group.

| Param         | Type                                                              | Description                       |
| ------------- | ----------------------------------------------------------------- | --------------------------------- |
| **`options`** | <code><a href="#creategroupoptions">CreateGroupOptions</a></code> | - The group information to create |

**Returns:** <code>Promise&lt;<a href="#creategroupresult">CreateGroupResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### deleteContactById(...)

```typescript
deleteContactById(options: DeleteContactByIdOptions) => Promise<void>
```

Delete a contact by ID.

| Param         | Type                                                                          | Description                       |
| ------------- | ----------------------------------------------------------------------------- | --------------------------------- |
| **`options`** | <code><a href="#deletecontactbyidoptions">DeleteContactByIdOptions</a></code> | - The ID of the contact to delete |

**Since:** 1.0.0

--------------------


### deleteGroupById(...)

```typescript
deleteGroupById(options: DeleteGroupByIdOptions) => Promise<void>
```

Delete a group by ID.

| Param         | Type                                                                      | Description                     |
| ------------- | ------------------------------------------------------------------------- | ------------------------------- |
| **`options`** | <code><a href="#deletegroupbyidoptions">DeleteGroupByIdOptions</a></code> | - The ID of the group to delete |

**Since:** 1.0.0

--------------------


### displayContactById(...)

```typescript
displayContactById(options: DisplayContactByIdOptions) => Promise<void>
```

Display a contact using the native contact viewer.

| Param         | Type                                                                            | Description                        |
| ------------- | ------------------------------------------------------------------------------- | ---------------------------------- |
| **`options`** | <code><a href="#displaycontactbyidoptions">DisplayContactByIdOptions</a></code> | - The ID of the contact to display |

**Since:** 1.0.0

--------------------


### displayCreateContact(...)

```typescript
displayCreateContact(options?: DisplayCreateContactOptions | undefined) => Promise<DisplayCreateContactResult>
```

Display the native create contact UI.

| Param         | Type                                                                                | Description                               |
| ------------- | ----------------------------------------------------------------------------------- | ----------------------------------------- |
| **`options`** | <code><a href="#displaycreatecontactoptions">DisplayCreateContactOptions</a></code> | - Optional pre-filled contact information |

**Returns:** <code>Promise&lt;<a href="#displaycreatecontactresult">DisplayCreateContactResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### displayUpdateContactById(...)

```typescript
displayUpdateContactById(options: DisplayUpdateContactByIdOptions) => Promise<void>
```

Display the native update contact UI for a specific contact.

| Param         | Type                                                                                        | Description                       |
| ------------- | ------------------------------------------------------------------------------------------- | --------------------------------- |
| **`options`** | <code><a href="#displayupdatecontactbyidoptions">DisplayUpdateContactByIdOptions</a></code> | - The ID of the contact to update |

**Since:** 1.0.0

--------------------


### getAccounts()

```typescript
getAccounts() => Promise<GetAccountsResult>
```

Get all accounts available on the device.

**Returns:** <code>Promise&lt;<a href="#getaccountsresult">GetAccountsResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getContactById(...)

```typescript
getContactById(options: GetContactByIdOptions) => Promise<GetContactByIdResult>
```

Get a specific contact by ID.

| Param         | Type                                                                    | Description                              |
| ------------- | ----------------------------------------------------------------------- | ---------------------------------------- |
| **`options`** | <code><a href="#getcontactbyidoptions">GetContactByIdOptions</a></code> | - The ID and optional fields to retrieve |

**Returns:** <code>Promise&lt;<a href="#getcontactbyidresult">GetContactByIdResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getContacts(...)

```typescript
getContacts(options?: GetContactsOptions | undefined) => Promise<GetContactsResult>
```

Get all contacts from the device.

| Param         | Type                                                              | Description                               |
| ------------- | ----------------------------------------------------------------- | ----------------------------------------- |
| **`options`** | <code><a href="#getcontactsoptions">GetContactsOptions</a></code> | - Optional filters and pagination options |

**Returns:** <code>Promise&lt;<a href="#getcontactsresult">GetContactsResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getGroupById(...)

```typescript
getGroupById(options: GetGroupByIdOptions) => Promise<GetGroupByIdResult>
```

Get a specific group by ID.

| Param         | Type                                                                | Description                       |
| ------------- | ------------------------------------------------------------------- | --------------------------------- |
| **`options`** | <code><a href="#getgroupbyidoptions">GetGroupByIdOptions</a></code> | - The ID of the group to retrieve |

**Returns:** <code>Promise&lt;<a href="#getgroupbyidresult">GetGroupByIdResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getGroups()

```typescript
getGroups() => Promise<GetGroupsResult>
```

Get all contact groups.

**Returns:** <code>Promise&lt;<a href="#getgroupsresult">GetGroupsResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### isAvailable()

```typescript
isAvailable() => Promise<IsAvailableResult>
```

Check if contacts are available on the device.

**Returns:** <code>Promise&lt;<a href="#isavailableresult">IsAvailableResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### isSupported()

```typescript
isSupported() => Promise<IsSupportedResult>
```

Check if the plugin is supported on the current platform.

**Returns:** <code>Promise&lt;<a href="#issupportedresult">IsSupportedResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### openSettings()

```typescript
openSettings() => Promise<void>
```

Open the device's contacts settings.

**Since:** 1.0.0

--------------------


### pickContact(...)

```typescript
pickContact(options?: PickContactsOptions | undefined) => Promise<PickContactResult>
```

<a href="#pick">Pick</a> a single contact using the native contact picker.

Same options as {@link pickContacts}. Without `property`, Android still
returns the full contact when `READ_CONTACTS` is granted.

| Param         | Type                                                                | Description                                            |
| ------------- | ------------------------------------------------------------------- | ------------------------------------------------------ |
| **`options`** | <code><a href="#pickcontactsoptions">PickContactsOptions</a></code> | - Optional fields to retrieve and picker configuration |

**Returns:** <code>Promise&lt;<a href="#pickcontactsresult">PickContactsResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### pickContacts(...)

```typescript
pickContacts(options?: PickContactsOptions | undefined) => Promise<PickContactsResult>
```

<a href="#pick">Pick</a> one or more contacts using the native contact picker.

On iOS this never requires a contacts permission.

On Android, `pickContacts()` without `property` still returns the full
contact when the app has `READ_CONTACTS`. Pass `property` only when you
want a single phone number, email address, or postal address and can omit
that permission (required to target Android 17 / API 37 without a Play
Console contacts declaration).

| Param         | Type                                                                | Description                                            |
| ------------- | ------------------------------------------------------------------- | ------------------------------------------------------ |
| **`options`** | <code><a href="#pickcontactsoptions">PickContactsOptions</a></code> | - Optional fields to retrieve and picker configuration |

**Returns:** <code>Promise&lt;<a href="#pickcontactsresult">PickContactsResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### updateContactById(...)

```typescript
updateContactById(options: UpdateContactByIdOptions) => Promise<void>
```

Update an existing contact by ID.

| Param         | Type                                                                          | Description                              |
| ------------- | ----------------------------------------------------------------------------- | ---------------------------------------- |
| **`options`** | <code><a href="#updatecontactbyidoptions">UpdateContactByIdOptions</a></code> | - The ID and updated contact information |

**Since:** 1.0.0

--------------------


### checkPermissions()

```typescript
checkPermissions() => Promise<PermissionStatus>
```

Check the current permission status for contacts.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 1.0.0

--------------------


### requestPermissions(...)

```typescript
requestPermissions(options?: RequestPermissionsOptions | undefined) => Promise<PermissionStatus>
```

Request permissions to access contacts.

| Param         | Type                                                                            | Description                                |
| ------------- | ------------------------------------------------------------------------------- | ------------------------------------------ |
| **`options`** | <code><a href="#requestpermissionsoptions">RequestPermissionsOptions</a></code> | - Optional specific permissions to request |

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------


### Interfaces


#### CountContactsResult

Result from counting contacts.

| Prop        | Type                | Description               | Since |
| ----------- | ------------------- | ------------------------- | ----- |
| **`count`** | <code>number</code> | Total number of contacts. | 1.0.0 |


#### CreateContactResult

Result from creating a contact.

| Prop     | Type                | Description                          | Since |
| -------- | ------------------- | ------------------------------------ | ----- |
| **`id`** | <code>string</code> | The ID of the newly created contact. | 1.0.0 |


#### CreateContactOptions

Options for creating a contact.

| Prop          | Type                                                                              | Description                                                                                           | Since |
| ------------- | --------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------- | ----- |
| **`contact`** | <code><a href="#omit">Omit</a>&lt;<a href="#contact">Contact</a>, 'id'&gt;</code> | <a href="#contact">Contact</a> information to create. The 'id' field will be generated automatically. | 1.0.0 |


#### Contact

<a href="#contact">Contact</a> information.

| Prop                   | Type                                          | Description                                                                                                                                                                                                                                               | Since |
| ---------------------- | --------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`id`**               | <code>string</code>                           | Unique identifier for the contact.                                                                                                                                                                                                                        | 1.0.0 |
| **`displayName`**      | <code>string</code>                           | Formatted name shown by the device for this contact. Derived from `CNContactFormatter` on iOS and `DISPLAY_NAME` on Android. Read-only: setting this when creating or updating a contact has no effect. Use `givenName` and `familyName` to write a name. | 8.1.0 |
| **`account`**          | <code><a href="#account">Account</a></code>   | <a href="#account">Account</a> information for the contact.                                                                                                                                                                                               | 1.0.0 |
| **`birthday`**         | <code><a href="#birthday">Birthday</a></code> | <a href="#birthday">Birthday</a> information for the contact.                                                                                                                                                                                             | 1.0.0 |
| **`emailAddresses`**   | <code>EmailAddress[]</code>                   | Email addresses for the contact.                                                                                                                                                                                                                          | 1.0.0 |
| **`familyName`**       | <code>string</code>                           | Family name (last name) of the contact.                                                                                                                                                                                                                   | 1.0.0 |
| **`fullName`**         | <code>string</code>                           | Full name of the contact.                                                                                                                                                                                                                                 | 1.0.0 |
| **`givenName`**        | <code>string</code>                           | Given name (first name) of the contact.                                                                                                                                                                                                                   | 1.0.0 |
| **`groupIds`**         | <code>string[]</code>                         | <a href="#group">Group</a> IDs the contact belongs to.                                                                                                                                                                                                    | 1.0.0 |
| **`jobTitle`**         | <code>string</code>                           | Job title of the contact.                                                                                                                                                                                                                                 | 1.0.0 |
| **`middleName`**       | <code>string</code>                           | Middle name of the contact.                                                                                                                                                                                                                               | 1.0.0 |
| **`namePrefix`**       | <code>string</code>                           | Name prefix (e.g., "Dr.", "Mr.", "Ms.") of the contact.                                                                                                                                                                                                   | 1.0.0 |
| **`nameSuffix`**       | <code>string</code>                           | Name suffix (e.g., "Jr.", "Sr.", "III") of the contact.                                                                                                                                                                                                   | 1.0.0 |
| **`note`**             | <code>string</code>                           | Notes about the contact.                                                                                                                                                                                                                                  | 1.0.0 |
| **`organizationName`** | <code>string</code>                           | Organization name of the contact.                                                                                                                                                                                                                         | 1.0.0 |
| **`phoneNumbers`**     | <code>PhoneNumber[]</code>                    | Phone numbers for the contact.                                                                                                                                                                                                                            | 1.0.0 |
| **`photo`**            | <code>string</code>                           | Base64-encoded photo of the contact.                                                                                                                                                                                                                      | 1.0.0 |
| **`postalAddresses`**  | <code>PostalAddress[]</code>                  | Postal addresses for the contact.                                                                                                                                                                                                                         | 1.0.0 |
| **`urlAddresses`**     | <code>UrlAddress[]</code>                     | URL addresses for the contact.                                                                                                                                                                                                                            | 1.0.0 |


#### Account

<a href="#account">Account</a> information for a contact.

| Prop       | Type                | Description              | Since |
| ---------- | ------------------- | ------------------------ | ----- |
| **`name`** | <code>string</code> | The name of the account. | 1.0.0 |
| **`type`** | <code>string</code> | The type of the account. | 1.0.0 |


#### Birthday

<a href="#birthday">Birthday</a> information for a contact.

| Prop        | Type                | Description                  | Since |
| ----------- | ------------------- | ---------------------------- | ----- |
| **`day`**   | <code>number</code> | The day of the month (1-31). | 1.0.0 |
| **`month`** | <code>number</code> | The month (1-12).            | 1.0.0 |
| **`year`**  | <code>number</code> | The year.                    | 1.0.0 |


#### EmailAddress

Email address information for a contact.

| Prop            | Type                                                          | Description                                | Since |
| --------------- | ------------------------------------------------------------- | ------------------------------------------ | ----- |
| **`value`**     | <code>string</code>                                           | The email address value.                   | 1.0.0 |
| **`type`**      | <code><a href="#emailaddresstype">EmailAddressType</a></code> | The type of email address.                 | 1.0.0 |
| **`label`**     | <code>string</code>                                           | Custom label for the email address.        | 1.0.0 |
| **`isPrimary`** | <code>boolean</code>                                          | Whether this is the primary email address. | 1.0.0 |


#### PhoneNumber

Phone number information for a contact.

| Prop            | Type                                                        | Description                               | Since |
| --------------- | ----------------------------------------------------------- | ----------------------------------------- | ----- |
| **`value`**     | <code>string</code>                                         | The phone number value.                   | 1.0.0 |
| **`type`**      | <code><a href="#phonenumbertype">PhoneNumberType</a></code> | The type of phone number.                 | 1.0.0 |
| **`label`**     | <code>string</code>                                         | Custom label for the phone number.        | 1.0.0 |
| **`isPrimary`** | <code>boolean</code>                                        | Whether this is the primary phone number. | 1.0.0 |


#### PostalAddress

Postal address information for a contact.

| Prop                 | Type                                                            | Description                                 | Since |
| -------------------- | --------------------------------------------------------------- | ------------------------------------------- | ----- |
| **`city`**           | <code>string</code>                                             | The city name.                              | 1.0.0 |
| **`country`**        | <code>string</code>                                             | The country name.                           | 1.0.0 |
| **`formatted`**      | <code>string</code>                                             | The formatted address string.               | 1.0.0 |
| **`isoCountryCode`** | <code>string</code>                                             | The ISO country code.                       | 1.0.0 |
| **`isPrimary`**      | <code>boolean</code>                                            | Whether this is the primary postal address. | 1.0.0 |
| **`label`**          | <code>string</code>                                             | Custom label for the postal address.        | 1.0.0 |
| **`neighborhood`**   | <code>string</code>                                             | The neighborhood name.                      | 1.0.0 |
| **`postalCode`**     | <code>string</code>                                             | The postal code.                            | 1.0.0 |
| **`state`**          | <code>string</code>                                             | The state or province name.                 | 1.0.0 |
| **`street`**         | <code>string</code>                                             | The street address.                         | 1.0.0 |
| **`type`**           | <code><a href="#postaladdresstype">PostalAddressType</a></code> | The type of postal address.                 | 1.0.0 |


#### UrlAddress

URL address information for a contact.

| Prop        | Type                                                      | Description               | Since |
| ----------- | --------------------------------------------------------- | ------------------------- | ----- |
| **`value`** | <code>string</code>                                       | The URL value.            | 1.0.0 |
| **`type`**  | <code><a href="#urladdresstype">UrlAddressType</a></code> | The type of URL.          | 1.0.0 |
| **`label`** | <code>string</code>                                       | Custom label for the URL. | 1.0.0 |


#### CreateGroupResult

Result from creating a group.

| Prop     | Type                | Description                        | Since |
| -------- | ------------------- | ---------------------------------- | ----- |
| **`id`** | <code>string</code> | The ID of the newly created group. | 1.0.0 |


#### CreateGroupOptions

Options for creating a group.

| Prop        | Type                                                                          | Description                                                                                       | Since |
| ----------- | ----------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- | ----- |
| **`group`** | <code><a href="#omit">Omit</a>&lt;<a href="#group">Group</a>, 'id'&gt;</code> | <a href="#group">Group</a> information to create. The 'id' field will be generated automatically. | 1.0.0 |


#### Group

<a href="#contact">Contact</a> group information.

| Prop       | Type                | Description                      | Since |
| ---------- | ------------------- | -------------------------------- | ----- |
| **`id`**   | <code>string</code> | Unique identifier for the group. | 1.0.0 |
| **`name`** | <code>string</code> | Name of the group.               | 1.0.0 |


#### DeleteContactByIdOptions

Options for deleting a contact by ID.

| Prop     | Type                | Description                      | Since |
| -------- | ------------------- | -------------------------------- | ----- |
| **`id`** | <code>string</code> | The ID of the contact to delete. | 1.0.0 |


#### DeleteGroupByIdOptions

Options for deleting a group by ID.

| Prop     | Type                | Description                    | Since |
| -------- | ------------------- | ------------------------------ | ----- |
| **`id`** | <code>string</code> | The ID of the group to delete. | 1.0.0 |


#### DisplayContactByIdOptions

Options for displaying a contact by ID.

| Prop     | Type                | Description                       | Since |
| -------- | ------------------- | --------------------------------- | ----- |
| **`id`** | <code>string</code> | The ID of the contact to display. | 1.0.0 |


#### DisplayCreateContactResult

Result from displaying the native create contact UI.

| Prop     | Type                | Description                                                                         | Since |
| -------- | ------------------- | ----------------------------------------------------------------------------------- | ----- |
| **`id`** | <code>string</code> | The ID of the created contact, if one was created. Undefined if the user cancelled. | 1.0.0 |


#### DisplayCreateContactOptions

Options for displaying the native create contact UI.

| Prop          | Type                                                                              | Description                                                | Since |
| ------------- | --------------------------------------------------------------------------------- | ---------------------------------------------------------- | ----- |
| **`contact`** | <code><a href="#omit">Omit</a>&lt;<a href="#contact">Contact</a>, 'id'&gt;</code> | Optional pre-filled contact information for the create UI. | 1.0.0 |


#### DisplayUpdateContactByIdOptions

Options for displaying the native update contact UI.

| Prop     | Type                | Description                      | Since |
| -------- | ------------------- | -------------------------------- | ----- |
| **`id`** | <code>string</code> | The ID of the contact to update. | 1.0.0 |


#### GetAccountsResult

Result from getting accounts.

| Prop           | Type                   | Description                               | Since |
| -------------- | ---------------------- | ----------------------------------------- | ----- |
| **`accounts`** | <code>Account[]</code> | List of accounts available on the device. | 1.0.0 |


#### GetContactByIdResult

Result from getting a contact by ID.

| Prop          | Type                                                | Description                        | Since |
| ------------- | --------------------------------------------------- | ---------------------------------- | ----- |
| **`contact`** | <code><a href="#contact">Contact</a> \| null</code> | The contact, or null if not found. | 1.0.0 |


#### GetContactByIdOptions

Options for getting a contact by ID.

| Prop         | Type                                                  | Description                                                                              | Since |
| ------------ | ----------------------------------------------------- | ---------------------------------------------------------------------------------------- | ----- |
| **`id`**     | <code>string</code>                                   | The ID of the contact to retrieve.                                                       | 1.0.0 |
| **`fields`** | <code>(keyof <a href="#contact">Contact</a>)[]</code> | Optional list of specific fields to retrieve. If not specified, all fields are returned. | 1.0.0 |


#### GetContactsResult

Result from getting contacts.

| Prop           | Type                   | Description       | Since |
| -------------- | ---------------------- | ----------------- | ----- |
| **`contacts`** | <code>Contact[]</code> | List of contacts. | 1.0.0 |


#### GetContactsOptions

Options for getting contacts.

| Prop         | Type                                                  | Description                                                                              | Since |
| ------------ | ----------------------------------------------------- | ---------------------------------------------------------------------------------------- | ----- |
| **`fields`** | <code>(keyof <a href="#contact">Contact</a>)[]</code> | Optional list of specific fields to retrieve. If not specified, all fields are returned. | 1.0.0 |
| **`limit`**  | <code>number</code>                                   | Maximum number of contacts to return.                                                    | 1.0.0 |
| **`offset`** | <code>number</code>                                   | Number of contacts to skip before starting to return results.                            | 1.0.0 |


#### GetGroupByIdResult

Result from getting a group by ID.

| Prop        | Type                                            | Description                      | Since |
| ----------- | ----------------------------------------------- | -------------------------------- | ----- |
| **`group`** | <code><a href="#group">Group</a> \| null</code> | The group, or null if not found. | 1.0.0 |


#### GetGroupByIdOptions

Options for getting a group by ID.

| Prop     | Type                | Description                      | Since |
| -------- | ------------------- | -------------------------------- | ----- |
| **`id`** | <code>string</code> | The ID of the group to retrieve. | 1.0.0 |


#### GetGroupsResult

Result from getting groups.

| Prop         | Type                 | Description     | Since |
| ------------ | -------------------- | --------------- | ----- |
| **`groups`** | <code>Group[]</code> | List of groups. | 1.0.0 |


#### IsAvailableResult

Result from checking if contacts are available on the device.

| Prop              | Type                 | Description                                    | Since |
| ----------------- | -------------------- | ---------------------------------------------- | ----- |
| **`isAvailable`** | <code>boolean</code> | Whether contacts are available on this device. | 1.0.0 |


#### IsSupportedResult

Result from checking if the plugin is supported on the platform.

| Prop              | Type                 | Description                                       | Since |
| ----------------- | -------------------- | ------------------------------------------------- | ----- |
| **`isSupported`** | <code>boolean</code> | Whether the plugin is supported on this platform. | 1.0.0 |


#### PickContactsResult

Result from picking contacts.

| Prop           | Type                   | Description                | Since |
| -------------- | ---------------------- | -------------------------- | ----- |
| **`contacts`** | <code>Contact[]</code> | List of selected contacts. | 1.0.0 |


#### PickContactsOptions

Options for picking contacts using the native contact picker.

| Prop           | Type                                                        | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | Since |
| -------------- | ----------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`fields`**   | <code>(keyof <a href="#contact">Contact</a>)[]</code>       | Optional list of specific fields to retrieve. If not specified, all fields are returned. Ignored when {@link <a href="#pickcontactsoptions">PickContactsOptions.property</a>} is set. The result then contains only `id`, `displayName`, and the selected property.                                                                                                                                                                                                                                                                   | 1.0.0 |
| **`multiple`** | <code>boolean</code>                                        | Whether to allow selecting multiple contacts. Default is false. Ignored when {@link <a href="#pickcontactsoptions">PickContactsOptions.property</a>} is set. Property picking always returns a single value.                                                                                                                                                                                                                                                                                                                          | 1.0.0 |
| **`property`** | <code><a href="#contactproperty">ContactProperty</a></code> | Restrict the picker to a single contact property. On Android this launches the picker against the phone, email, or postal address table and reads the granted data row. That requires no `READ_CONTACTS` permission on any Android version, which is required for apps that only pick a contact detail and target Android 17 (API 37) or later under the Google Play Contacts Permissions policy. On iOS the picker lets the user choose one phone number, email address, or postal address. It never requires a contacts permission. | 8.1.0 |


#### UpdateContactByIdOptions

Options for updating a contact by ID.

| Prop          | Type                                                                              | Description                      | Since |
| ------------- | --------------------------------------------------------------------------------- | -------------------------------- | ----- |
| **`id`**      | <code>string</code>                                                               | The ID of the contact to update. | 1.0.0 |
| **`contact`** | <code><a href="#omit">Omit</a>&lt;<a href="#contact">Contact</a>, 'id'&gt;</code> | Updated contact information.     | 1.0.0 |


#### PermissionStatus

Status of contacts permissions.

| Prop                | Type                                                                        | Description                            | Since |
| ------------------- | --------------------------------------------------------------------------- | -------------------------------------- | ----- |
| **`readContacts`**  | <code><a href="#contactspermissionstate">ContactsPermissionState</a></code> | Permission state for reading contacts. | 1.0.0 |
| **`writeContacts`** | <code><a href="#contactspermissionstate">ContactsPermissionState</a></code> | Permission state for writing contacts. | 1.0.0 |


#### RequestPermissionsOptions

Options for requesting contacts permissions.

| Prop              | Type                                  | Description                                                                          | Since |
| ----------------- | ------------------------------------- | ------------------------------------------------------------------------------------ | ----- |
| **`permissions`** | <code>ContactsPermissionType[]</code> | Specific permissions to request. If not provided, all permissions will be requested. | 1.0.0 |


### Type Aliases


#### Omit

Construct a type with the properties of T except for those in type K.

<code><a href="#pick">Pick</a>&lt;T, <a href="#exclude">Exclude</a>&lt;keyof T, K&gt;&gt;</code>


#### Pick

From T, pick a set of properties whose keys are in the union K

<code>{ [P in K]: T[P]; }</code>


#### Exclude

<a href="#exclude">Exclude</a> from T those types that are assignable to U

<code>T extends U ? never : T</code>


#### EmailAddressType

Type of email address.

<code>'CUSTOM' | 'HOME' | 'ICLOUD' | 'OTHER' | 'WORK'</code>


#### PhoneNumberType

Type of phone number.

<code>'ASSISTANT' | 'CALLBACK' | 'CAR' | 'COMPANY_MAIN' | 'CUSTOM' | 'FAX_HOME' | 'FAX_WORK' | 'HOME' | 'HOME_FAX' | 'ISDN' | 'MAIN' | 'MMS' | 'MOBILE' | 'OTHER' | 'OTHER_FAX' | 'PAGER' | 'RADIO' | 'TELEX' | 'TTY_TDD' | 'WORK' | 'WORK_MOBILE' | 'WORK_PAGER'</code>


#### PostalAddressType

Type of postal address.

<code>'CUSTOM' | 'HOME' | 'OTHER' | 'WORK'</code>


#### UrlAddressType

Type of URL address.

<code>'BLOG' | 'CUSTOM' | 'FTP' | 'HOME' | 'HOMEPAGE' | 'OTHER' | 'PROFILE' | 'SCHOOL' | 'WORK'</code>


#### ContactField

Field names available in a <a href="#contact">Contact</a> object.

<code>keyof <a href="#contact">Contact</a></code>


#### PickContactOptions

Alias for <a href="#pickcontactsoptions">PickContactsOptions</a>.

<code><a href="#pickcontactsoptions">PickContactsOptions</a></code>


#### PickContactResult

Alias for <a href="#pickcontactsresult">PickContactsResult</a>.

<code><a href="#pickcontactsresult">PickContactsResult</a></code>


#### ContactsPermissionState

Permission state for contacts access, including the 'limited' state for iOS 18+.

<code><a href="#permissionstate">PermissionState</a> | 'limited'</code>


#### PermissionState

<code>'prompt' | 'prompt-with-rationale' | 'granted' | 'denied'</code>


#### ContactsPermissionType

Type of contacts permission to request.

<code>'readContacts' | 'writeContacts'</code>


### Enums


#### ContactProperty

| Members             | Value                        | Description              | Since |
| ------------------- | ---------------------------- | ------------------------ | ----- |
| **`PhoneNumber`**   | <code>'phoneNumber'</code>   | A single phone number.   | 8.1.0 |
| **`EmailAddress`**  | <code>'emailAddress'</code>  | A single email address.  | 8.1.0 |
| **`PostalAddress`** | <code>'postalAddress'</code> | A single postal address. | 8.1.0 |

</docgen-api>

### Credit

This plugin was inspired from: https://github.com/kesha-antonov/react-native-background-downloader
