import Foundation
#if !SKIP
import Security
#endif

class KeychainHelper {
    static let shared = KeychainHelper()
    
    private let service = "com.angermanagementapp.keys"
    
    private init() {}
    
    func save(key: String, value: String) -> Bool {
        #if !SKIP
        guard let data = value.data(using: String.Encoding.utf8) else { return false }
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        
        // Delete existing item
        SecItemDelete(query as CFDictionary)
        
        // Add new item
        let status = SecItemAdd(query as CFDictionary, nil)
        return status == errSecSuccess
        #else
        // Android: Use SharedPreferences or EncryptedSharedPreferences
        // For now, return false to indicate not implemented
        return false
        #endif
    }
    
    func get(key: String) -> String? {
        #if !SKIP
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        guard status == errSecSuccess,
              let data = result as? Data,
              let value = String(data: data, encoding: String.Encoding.utf8) else {
            return nil
        }
        
        return value
        #else
        // Android: Use SharedPreferences or EncryptedSharedPreferences
        // For now, return nil to indicate not implemented
        return nil
        #endif
    }
    
    func delete(key: String) -> Bool {
        #if !SKIP
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        return status == errSecSuccess || status == errSecItemNotFound
        #else
        // Android: Use SharedPreferences or EncryptedSharedPreferences
        // For now, return false to indicate not implemented
        return false
        #endif
    }
}

