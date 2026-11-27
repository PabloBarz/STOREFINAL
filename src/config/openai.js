import OpenAI from "openai";
import "dotenv/config";

const endpoint = process.env.AZURE_OPENAI_ENDPOINT;

if (!endpoint || !process.env.AZURE_OPENAI_API_KEY) {
    throw new Error("Faltan las credenciales de Azure AI Foundry");
}

const openai = new OpenAI({
    baseURL: endpoint,
    apiKey: process.env.AZURE_OPENAI_API_KEY
});

export default openai;