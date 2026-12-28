public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct StorageError: Hashable, Sendable, XML.Coded {
        public var code: Microsoft.Azure.Storage.Blob.StorageError.Code?
        public var message: String?
        public var copySourceStatusCode: Int32?
        public var copySourceErrorCode: String?
        public var copySourceErrorMessage: String?

        public init(
            code: Microsoft.Azure.Storage.Blob.StorageError.Code? = nil,
            message: String? = nil,
            copySourceStatusCode: Int32? = nil,
            copySourceErrorCode: String? = nil,
            copySourceErrorMessage: String? = nil
        ) {
            self.code = code
            self.message = message
            self.copySourceStatusCode = copySourceStatusCode
            self.copySourceErrorCode = copySourceErrorCode
            self.copySourceErrorMessage = copySourceErrorMessage
        }
    }
}

extension Microsoft.Azure.Storage.Blob.StorageError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AccountAlreadyExists": .accountAlreadyExists
            case "AccountBeingCreated": .accountBeingCreated
            case "AccountIsDisabled": .accountIsDisabled
            case "AuthenticationFailed": .authenticationFailed
            case "AuthorizationFailure": .authorizationFailure
            case "ConditionHeadersNotSupported": .conditionHeadersNotSupported
            case "ConditionNotMet": .conditionNotMet
            case "EmptyMetadataKey": .emptyMetadataKey
            case "IncrementalCopyOfEarlierSnapshotNotAllowed": .incrementalCopyOfEarlierSnapshotNotAllowed
            case "InsufficientAccountPermissions": .insufficientAccountPermissions
            case "InternalError": .internalError
            case "InvalidAuthenticationInfo": .invalidAuthenticationInfo
            case "InvalidHeaderValue": .invalidHeaderValue
            case "InvalidHttpVerb": .invalidHttpVerb
            case "InvalidInput": .invalidInput
            case "InvalidMd5": .invalidMd5
            case "InvalidMetadata": .invalidMetadata
            case "InvalidQueryParameterValue": .invalidQueryParameterValue
            case "InvalidRange": .invalidRange
            case "InvalidRequestUrl": .invalidRequestUrl
            case "InvalidResourceName": .invalidResourceName
            case "InvalidUri": .invalidUri
            case "InvalidXmlDocument": .invalidXmlDocument
            case "InvalidXmlNodeValue": .invalidXmlNodeValue
            case "Md5Mismatch": .md5Mismatch
            case "MetadataTooLarge": .metadataTooLarge
            case "MissingContentLengthHeader": .missingContentLengthHeader
            case "MissingRequiredXmlNode": .missingRequiredXmlNode
            case "MissingRequiredHeader": .missingRequiredHeader
            case "MissingRequiredQueryParameter": .missingRequiredQueryParameter
            case "MultipleConditionHeadersNotSupported": .multipleConditionHeadersNotSupported
            case "NoAuthenticationInformation": .noAuthenticationInformation
            case "OperationTimedOut": .operationTimedOut
            case "OutOfRangeInput": .outOfRangeInput
            case "OutOfRangeQueryParameterValue": .outOfRangeQueryParameterValue
            case "RequestBodyTooLarge": .requestBodyTooLarge
            case "ResourceTypeMismatch": .resourceTypeMismatch
            case "RequestUrlFailedToParse": .requestUrlFailedToParse
            case "ResourceAlreadyExists": .resourceAlreadyExists
            case "ResourceNotFound": .resourceNotFound
            case "ServerBusy": .serverBusy
            case "UnsupportedHeader": .unsupportedHeader
            case "UnsupportedXmlNode": .unsupportedXmlNode
            case "UnsupportedQueryParameter": .unsupportedQueryParameter
            case "UnsupportedHttpVerb": .unsupportedHttpVerb
            case "AppendPositionConditionNotMet": .appendPositionConditionNotMet
            case "BlobAlreadyExists": .blobAlreadyExists
            case "BlobImmutableDueToPolicy": .blobImmutableDueToPolicy
            case "BlobNotFound": .blobNotFound
            case "BlobOverwritten": .blobOverwritten
            case "BlobTierInadequateForContentLength": .blobTierInadequateForContentLength
            case "BlobUsesCustomerSpecifiedEncryption": .blobUsesCustomerSpecifiedEncryption
            case "BlockCountExceedsLimit": .blockCountExceedsLimit
            case "BlockListTooLong": .blockListTooLong
            case "CannotChangeToLowerTier": .cannotChangeToLowerTier
            case "CannotVerifyCopySource": .cannotVerifyCopySource
            case "ContainerAlreadyExists": .containerAlreadyExists
            case "ContainerBeingDeleted": .containerBeingDeleted
            case "ContainerDisabled": .containerDisabled
            case "ContainerNotFound": .containerNotFound
            case "ContentLengthLargerThanTierLimit": .contentLengthLargerThanTierLimit
            case "CopyAcrossAccountsNotSupported": .copyAcrossAccountsNotSupported
            case "CopyIdMismatch": .copyIdMismatch
            case "FeatureVersionMismatch": .featureVersionMismatch
            case "FeatureNotEnabled": .featureNotEnabled
            case "IncrementalCopyBlobMismatch": .incrementalCopyBlobMismatch
            case "IncrementalCopyOfEarlierVersionSnapshotNotAllowed": .incrementalCopyOfEarlierVersionSnapshotNotAllowed
            case "IncrementalCopySourceMustBeSnapshot": .incrementalCopySourceMustBeSnapshot
            case "InfiniteLeaseDurationRequired": .infiniteLeaseDurationRequired
            case "InvalidBlobOrBlock": .invalidBlobOrBlock
            case "InvalidBlobTier": .invalidBlobTier
            case "InvalidBlobType": .invalidBlobType
            case "InvalidBlockId": .invalidBlockId
            case "InvalidBlockList": .invalidBlockList
            case "InvalidOperation": .invalidOperation
            case "InvalidPageRange": .invalidPageRange
            case "InvalidSourceBlobType": .invalidSourceBlobType
            case "InvalidSourceBlobUrl": .invalidSourceBlobUrl
            case "InvalidVersionForPageBlobOperation": .invalidVersionForPageBlobOperation
            case "LeaseAlreadyPresent": .leaseAlreadyPresent
            case "LeaseAlreadyBroken": .leaseAlreadyBroken
            case "LeaseIdMismatchWithBlobOperation": .leaseIdMismatchWithBlobOperation
            case "LeaseIdMismatchWithContainerOperation": .leaseIdMismatchWithContainerOperation
            case "LeaseIdMismatchWithLeaseOperation": .leaseIdMismatchWithLeaseOperation
            case "LeaseIdMissing": .leaseIdMissing
            case "LeaseIsBreakingAndCannotBeAcquired": .leaseIsBreakingAndCannotBeAcquired
            case "LeaseIsBreakingAndCannotBeChanged": .leaseIsBreakingAndCannotBeChanged
            case "LeaseIsBrokenAndCannotBeRenewed": .leaseIsBrokenAndCannotBeRenewed
            case "LeaseLost": .leaseLost
            case "LeaseNotPresentWithBlobOperation": .leaseNotPresentWithBlobOperation
            case "LeaseNotPresentWithContainerOperation": .leaseNotPresentWithContainerOperation
            case "LeaseNotPresentWithLeaseOperation": .leaseNotPresentWithLeaseOperation
            case "MaxBlobSizeConditionNotMet": .maxBlobSizeConditionNotMet
            case "NoPendingCopyOperation": .noPendingCopyOperation
            case "OperationNotAllowedOnIncrementalCopyBlob": .operationNotAllowedOnIncrementalCopyBlob
            case "PendingCopyOperation": .pendingCopyOperation
            case "PreviousSnapshotNotFound": .previousSnapshotNotFound
            case "PreviousSnapshotOperationNotSupported": .previousSnapshotOperationNotSupported
            case "PreviousSnapshotCannotBeNewer": .previousSnapshotCannotBeNewer
            case "SequenceNumberConditionNotMet": .sequenceNumberConditionNotMet
            case "SequenceNumberIncrementTooLarge": .sequenceNumberIncrementTooLarge
            case "SnapshotCountExceeded": .snapshotCountExceeded
            case "SnapshotOperationRateExceeded": .snapshotOperationRateExceeded
            case "SnapshotsPresent": .snapshotsPresent
            case "SourceConditionNotMet": .sourceConditionNotMet
            case "SystemInUse": .systemInUse
            case "TargetConditionNotMet": .targetConditionNotMet
            case "UnauthorizedBlobOverwrite": .unauthorizedBlobOverwrite
            case "BlobBeingRehydrated": .blobBeingRehydrated
            case "BlobArchived": .blobArchived
            case "BlobNotArchived": .blobNotArchived
            case "AuthorizationSourceIPMismatch": .authorizationSourceIpMismatch
            case "AuthorizationProtocolMismatch": .authorizationProtocolMismatch
            case "AuthorizationPermissionMismatch": .authorizationPermissionMismatch
            case "AuthorizationServiceMismatch": .authorizationServiceMismatch
            case "AuthorizationResourceTypeMismatch": .authorizationResourceTypeMismatch
            case "BlobAccessTierNotSupportedForAccountType": .blobAccessTierNotSupportedForAccountType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountAlreadyExists: "AccountAlreadyExists"
        case .accountBeingCreated: "AccountBeingCreated"
        case .accountIsDisabled: "AccountIsDisabled"
        case .authenticationFailed: "AuthenticationFailed"
        case .authorizationFailure: "AuthorizationFailure"
        case .conditionHeadersNotSupported: "ConditionHeadersNotSupported"
        case .conditionNotMet: "ConditionNotMet"
        case .emptyMetadataKey: "EmptyMetadataKey"
        case .incrementalCopyOfEarlierSnapshotNotAllowed: "IncrementalCopyOfEarlierSnapshotNotAllowed"
        case .insufficientAccountPermissions: "InsufficientAccountPermissions"
        case .internalError: "InternalError"
        case .invalidAuthenticationInfo: "InvalidAuthenticationInfo"
        case .invalidHeaderValue: "InvalidHeaderValue"
        case .invalidHttpVerb: "InvalidHttpVerb"
        case .invalidInput: "InvalidInput"
        case .invalidMd5: "InvalidMd5"
        case .invalidMetadata: "InvalidMetadata"
        case .invalidQueryParameterValue: "InvalidQueryParameterValue"
        case .invalidRange: "InvalidRange"
        case .invalidRequestUrl: "InvalidRequestUrl"
        case .invalidResourceName: "InvalidResourceName"
        case .invalidUri: "InvalidUri"
        case .invalidXmlDocument: "InvalidXmlDocument"
        case .invalidXmlNodeValue: "InvalidXmlNodeValue"
        case .md5Mismatch: "Md5Mismatch"
        case .metadataTooLarge: "MetadataTooLarge"
        case .missingContentLengthHeader: "MissingContentLengthHeader"
        case .missingRequiredXmlNode: "MissingRequiredXmlNode"
        case .missingRequiredHeader: "MissingRequiredHeader"
        case .missingRequiredQueryParameter: "MissingRequiredQueryParameter"
        case .multipleConditionHeadersNotSupported: "MultipleConditionHeadersNotSupported"
        case .noAuthenticationInformation: "NoAuthenticationInformation"
        case .operationTimedOut: "OperationTimedOut"
        case .outOfRangeInput: "OutOfRangeInput"
        case .outOfRangeQueryParameterValue: "OutOfRangeQueryParameterValue"
        case .requestBodyTooLarge: "RequestBodyTooLarge"
        case .resourceTypeMismatch: "ResourceTypeMismatch"
        case .requestUrlFailedToParse: "RequestUrlFailedToParse"
        case .resourceAlreadyExists: "ResourceAlreadyExists"
        case .resourceNotFound: "ResourceNotFound"
        case .serverBusy: "ServerBusy"
        case .unsupportedHeader: "UnsupportedHeader"
        case .unsupportedXmlNode: "UnsupportedXmlNode"
        case .unsupportedQueryParameter: "UnsupportedQueryParameter"
        case .unsupportedHttpVerb: "UnsupportedHttpVerb"
        case .appendPositionConditionNotMet: "AppendPositionConditionNotMet"
        case .blobAlreadyExists: "BlobAlreadyExists"
        case .blobImmutableDueToPolicy: "BlobImmutableDueToPolicy"
        case .blobNotFound: "BlobNotFound"
        case .blobOverwritten: "BlobOverwritten"
        case .blobTierInadequateForContentLength: "BlobTierInadequateForContentLength"
        case .blobUsesCustomerSpecifiedEncryption: "BlobUsesCustomerSpecifiedEncryption"
        case .blockCountExceedsLimit: "BlockCountExceedsLimit"
        case .blockListTooLong: "BlockListTooLong"
        case .cannotChangeToLowerTier: "CannotChangeToLowerTier"
        case .cannotVerifyCopySource: "CannotVerifyCopySource"
        case .containerAlreadyExists: "ContainerAlreadyExists"
        case .containerBeingDeleted: "ContainerBeingDeleted"
        case .containerDisabled: "ContainerDisabled"
        case .containerNotFound: "ContainerNotFound"
        case .contentLengthLargerThanTierLimit: "ContentLengthLargerThanTierLimit"
        case .copyAcrossAccountsNotSupported: "CopyAcrossAccountsNotSupported"
        case .copyIdMismatch: "CopyIdMismatch"
        case .featureVersionMismatch: "FeatureVersionMismatch"
        case .featureNotEnabled: "FeatureNotEnabled"
        case .incrementalCopyBlobMismatch: "IncrementalCopyBlobMismatch"
        case .incrementalCopyOfEarlierVersionSnapshotNotAllowed: "IncrementalCopyOfEarlierVersionSnapshotNotAllowed"
        case .incrementalCopySourceMustBeSnapshot: "IncrementalCopySourceMustBeSnapshot"
        case .infiniteLeaseDurationRequired: "InfiniteLeaseDurationRequired"
        case .invalidBlobOrBlock: "InvalidBlobOrBlock"
        case .invalidBlobTier: "InvalidBlobTier"
        case .invalidBlobType: "InvalidBlobType"
        case .invalidBlockId: "InvalidBlockId"
        case .invalidBlockList: "InvalidBlockList"
        case .invalidOperation: "InvalidOperation"
        case .invalidPageRange: "InvalidPageRange"
        case .invalidSourceBlobType: "InvalidSourceBlobType"
        case .invalidSourceBlobUrl: "InvalidSourceBlobUrl"
        case .invalidVersionForPageBlobOperation: "InvalidVersionForPageBlobOperation"
        case .leaseAlreadyPresent: "LeaseAlreadyPresent"
        case .leaseAlreadyBroken: "LeaseAlreadyBroken"
        case .leaseIdMismatchWithBlobOperation: "LeaseIdMismatchWithBlobOperation"
        case .leaseIdMismatchWithContainerOperation: "LeaseIdMismatchWithContainerOperation"
        case .leaseIdMismatchWithLeaseOperation: "LeaseIdMismatchWithLeaseOperation"
        case .leaseIdMissing: "LeaseIdMissing"
        case .leaseIsBreakingAndCannotBeAcquired: "LeaseIsBreakingAndCannotBeAcquired"
        case .leaseIsBreakingAndCannotBeChanged: "LeaseIsBreakingAndCannotBeChanged"
        case .leaseIsBrokenAndCannotBeRenewed: "LeaseIsBrokenAndCannotBeRenewed"
        case .leaseLost: "LeaseLost"
        case .leaseNotPresentWithBlobOperation: "LeaseNotPresentWithBlobOperation"
        case .leaseNotPresentWithContainerOperation: "LeaseNotPresentWithContainerOperation"
        case .leaseNotPresentWithLeaseOperation: "LeaseNotPresentWithLeaseOperation"
        case .maxBlobSizeConditionNotMet: "MaxBlobSizeConditionNotMet"
        case .noPendingCopyOperation: "NoPendingCopyOperation"
        case .operationNotAllowedOnIncrementalCopyBlob: "OperationNotAllowedOnIncrementalCopyBlob"
        case .pendingCopyOperation: "PendingCopyOperation"
        case .previousSnapshotNotFound: "PreviousSnapshotNotFound"
        case .previousSnapshotOperationNotSupported: "PreviousSnapshotOperationNotSupported"
        case .previousSnapshotCannotBeNewer: "PreviousSnapshotCannotBeNewer"
        case .sequenceNumberConditionNotMet: "SequenceNumberConditionNotMet"
        case .sequenceNumberIncrementTooLarge: "SequenceNumberIncrementTooLarge"
        case .snapshotCountExceeded: "SnapshotCountExceeded"
        case .snapshotOperationRateExceeded: "SnapshotOperationRateExceeded"
        case .snapshotsPresent: "SnapshotsPresent"
        case .sourceConditionNotMet: "SourceConditionNotMet"
        case .systemInUse: "SystemInUse"
        case .targetConditionNotMet: "TargetConditionNotMet"
        case .unauthorizedBlobOverwrite: "UnauthorizedBlobOverwrite"
        case .blobBeingRehydrated: "BlobBeingRehydrated"
        case .blobArchived: "BlobArchived"
        case .blobNotArchived: "BlobNotArchived"
        case .authorizationSourceIpMismatch: "AuthorizationSourceIPMismatch"
        case .authorizationProtocolMismatch: "AuthorizationProtocolMismatch"
        case .authorizationPermissionMismatch: "AuthorizationPermissionMismatch"
        case .authorizationServiceMismatch: "AuthorizationServiceMismatch"
        case .authorizationResourceTypeMismatch: "AuthorizationResourceTypeMismatch"
        case .blobAccessTierNotSupportedForAccountType: "BlobAccessTierNotSupportedForAccountType"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.StorageError {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    code: try XML.Member("Code", Microsoft.Azure.Storage.Blob.StorageError.Code.markup).optional(in: xml),
                    message: try XML.Member("Message", String.markup).optional(in: xml),
                    copySourceStatusCode: try XML.Member("CopySourceStatusCode", Int32.markup).optional(in: xml),
                    copySourceErrorCode: try XML.Member("CopySourceErrorCode", String.markup).optional(in: xml),
                    copySourceErrorMessage: try XML.Member("CopySourceErrorMessage", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Code", Microsoft.Azure.Storage.Blob.StorageError.Code.markup).write(value.code, into: &xml)
                try XML.Member("Message", String.markup).write(value.message, into: &xml)
                try XML.Member("CopySourceStatusCode", Int32.markup).write(value.copySourceStatusCode, into: &xml)
                try XML.Member("CopySourceErrorCode", String.markup).write(value.copySourceErrorCode, into: &xml)
                try XML.Member("CopySourceErrorMessage", String.markup).write(value.copySourceErrorMessage, into: &xml)
            }
        )
    }
}

extension Microsoft.Azure.Storage.Blob.StorageError {
    public enum Code: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case accountAlreadyExists
        case accountBeingCreated
        case accountIsDisabled
        case authenticationFailed
        case authorizationFailure
        case conditionHeadersNotSupported
        case conditionNotMet
        case emptyMetadataKey
        case incrementalCopyOfEarlierSnapshotNotAllowed
        case insufficientAccountPermissions
        case internalError
        case invalidAuthenticationInfo
        case invalidHeaderValue
        case invalidHttpVerb
        case invalidInput
        case invalidMd5
        case invalidMetadata
        case invalidQueryParameterValue
        case invalidRange
        case invalidRequestUrl
        case invalidResourceName
        case invalidUri
        case invalidXmlDocument
        case invalidXmlNodeValue
        case md5Mismatch
        case metadataTooLarge
        case missingContentLengthHeader
        case missingRequiredXmlNode
        case missingRequiredHeader
        case missingRequiredQueryParameter
        case multipleConditionHeadersNotSupported
        case noAuthenticationInformation
        case operationTimedOut
        case outOfRangeInput
        case outOfRangeQueryParameterValue
        case requestBodyTooLarge
        case resourceTypeMismatch
        case requestUrlFailedToParse
        case resourceAlreadyExists
        case resourceNotFound
        case serverBusy
        case unsupportedHeader
        case unsupportedXmlNode
        case unsupportedQueryParameter
        case unsupportedHttpVerb
        case appendPositionConditionNotMet
        case blobAlreadyExists
        case blobImmutableDueToPolicy
        case blobNotFound
        case blobOverwritten
        case blobTierInadequateForContentLength
        case blobUsesCustomerSpecifiedEncryption
        case blockCountExceedsLimit
        case blockListTooLong
        case cannotChangeToLowerTier
        case cannotVerifyCopySource
        case containerAlreadyExists
        case containerBeingDeleted
        case containerDisabled
        case containerNotFound
        case contentLengthLargerThanTierLimit
        case copyAcrossAccountsNotSupported
        case copyIdMismatch
        case featureVersionMismatch
        case featureNotEnabled
        case incrementalCopyBlobMismatch
        case incrementalCopyOfEarlierVersionSnapshotNotAllowed
        case incrementalCopySourceMustBeSnapshot
        case infiniteLeaseDurationRequired
        case invalidBlobOrBlock
        case invalidBlobTier
        case invalidBlobType
        case invalidBlockId
        case invalidBlockList
        case invalidOperation
        case invalidPageRange
        case invalidSourceBlobType
        case invalidSourceBlobUrl
        case invalidVersionForPageBlobOperation
        case leaseAlreadyPresent
        case leaseAlreadyBroken
        case leaseIdMismatchWithBlobOperation
        case leaseIdMismatchWithContainerOperation
        case leaseIdMismatchWithLeaseOperation
        case leaseIdMissing
        case leaseIsBreakingAndCannotBeAcquired
        case leaseIsBreakingAndCannotBeChanged
        case leaseIsBrokenAndCannotBeRenewed
        case leaseLost
        case leaseNotPresentWithBlobOperation
        case leaseNotPresentWithContainerOperation
        case leaseNotPresentWithLeaseOperation
        case maxBlobSizeConditionNotMet
        case noPendingCopyOperation
        case operationNotAllowedOnIncrementalCopyBlob
        case pendingCopyOperation
        case previousSnapshotNotFound
        case previousSnapshotOperationNotSupported
        case previousSnapshotCannotBeNewer
        case sequenceNumberConditionNotMet
        case sequenceNumberIncrementTooLarge
        case snapshotCountExceeded
        case snapshotOperationRateExceeded
        case snapshotsPresent
        case sourceConditionNotMet
        case systemInUse
        case targetConditionNotMet
        case unauthorizedBlobOverwrite
        case blobBeingRehydrated
        case blobArchived
        case blobNotArchived
        case authorizationSourceIpMismatch
        case authorizationProtocolMismatch
        case authorizationPermissionMismatch
        case authorizationServiceMismatch
        case authorizationResourceTypeMismatch
        case blobAccessTierNotSupportedForAccountType
        case other(String)
    }
}
