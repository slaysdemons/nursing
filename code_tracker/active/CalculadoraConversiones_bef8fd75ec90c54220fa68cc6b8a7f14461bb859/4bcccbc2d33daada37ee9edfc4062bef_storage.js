Îimport AsyncStorage from '@react-native-async-storage/async-storage';

const USERS_KEY = '@users_data';

// --- GESTIÃ“N DE USUARIOS ---

// Registrar un nuevo usuario
export const registerUser = async (username, password) => {
    try {
        const usersJson = await AsyncStorage.getItem(USERS_KEY);
        const users = usersJson ? JSON.parse(usersJson) : {};

        if (users[username]) {
            return { success: false, message: "El usuario ya existe" };
        }

        users[username] = { password }; // En una app real, la contraseÃ±a deberÃ­a estar hasheada
        await AsyncStorage.setItem(USERS_KEY, JSON.stringify(users));
        return { success: true };
    } catch (e) {
        console.error("Error registrando usuario:", e);
        return { success: false, message: "Error de sistema" };
    }
};

// Iniciar sesiÃ³n
export const loginUser = async (username, password) => {
    try {
        const usersJson = await AsyncStorage.getItem(USERS_KEY);
        const users = usersJson ? JSON.parse(usersJson) : {};

        if (users[username] && users[username].password === password) {
            return { success: true };
        }
        return { success: false, message: "Usuario o contraseÃ±a incorrectos" };
    } catch (e) {
        console.error("Error en login:", e);
        return { success: false, message: "Error de sistema" };
    }
};

// --- GESTIÃ“N DE HISTORIAL (POR USUARIO) ---

const getHistoryKey = (username) => `@history_${username}`;

// Guardar una nueva conversiÃ³n para un usuario especÃ­fico
export const saveConversion = async (username, conversion) => {
    if (!username) return;
    try {
        const key = getHistoryKey(username);
        const existingHistory = await getHistory(username);
        const newHistory = [conversion, ...existingHistory];
        await AsyncStorage.setItem(key, JSON.stringify(newHistory));
    } catch (e) {
        console.error("Error guardando conversiÃ³n:", e);
    }
};

// Obtener historial de un usuario especÃ­fico
export const getHistory = async (username) => {
    if (!username) return [];
    try {
        const key = getHistoryKey(username);
        const jsonValue = await AsyncStorage.getItem(key);
        return jsonValue != null ? JSON.parse(jsonValue) : [];
    } catch (e) {
        console.error("Error obteniendo historial:", e);
        return [];
    }
};

// Borrar historial de un usuario especÃ­fico
export const clearHistory = async (username) => {
    if (!username) return;
    try {
        const key = getHistoryKey(username);
        await AsyncStorage.removeItem(key);
    } catch (e) {
        console.error("Error borrando historial:", e);
    }
};
O *cascade08OP*cascade08PQ *cascade08QR*cascade08RS *cascade08ST*cascade08T] *cascade08]¶*cascade08¶¹ *cascade08¹Â*cascade08ÂÄ *cascade08ÄÅ*cascade08ÅÆ *cascade08Æ”*cascade08”• *cascade08•Â*cascade08ÂÄ *cascade08Äü*cascade08üý *cascade08ýÈ*cascade08ÈÉ *cascade08Éñ*cascade08ñô *cascade08ôø*cascade08øù *cascade08ùþ*cascade08þÿ *cascade08ÿ‡*cascade08‡ˆ *cascade08ˆü*cascade08ü¡ *cascade08¡½*cascade08½ä *cascade08äî*cascade08î„ *cascade08„ *cascade08 µ *cascade08µã*cascade08ã† *cascade08†Ž*cascade08ŽØ *cascade08ØÜ*cascade08ÜÞ *cascade08Þß*cascade08ßà *cascade08àá*cascade08áâ *cascade08âç*cascade08çè *cascade08èð*cascade08ðñ *cascade08ñ÷*cascade08÷… *cascade08…Ÿ*cascade08ŸÂ *cascade08ÂÊ*cascade08ÊÖ *cascade08Öõ*cascade08õŠ *cascade08Š¸*cascade08¸ß *cascade08ßâ*cascade08â§ *cascade08§Á*cascade08Áæ *cascade08æî*cascade08îú *cascade08ú–*cascade08–¥ *cascade08¥Ó*cascade08Óñ *cascade08ñô*cascade08ôÎ *cascade08"(bef8fd75ec90c54220fa68cc6b8a7f14461bb8592Ofile:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/src/utils/storage.js::file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones