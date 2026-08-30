import { appendFile } from "node:fs/promises"
import { join } from "node:path"
import { Context } from "hono"

export type writelogspayload = {
    message : string,
    status : string,
    procces : string,
    timestamp : Date
}

export const writeLogs = (logData : writelogspayload) => {
    const logEntry = `${logData.timestamp} - ${logData.message} - ${logData.status} - ${logData.procces}\n`;
    const filepath = join(process.cwd(),'src','logs','logfile','logs-system.txt');
    try {
        appendFile(filepath , logEntry);
        console.log("Logs berhasil ditulis")
    } catch (error) {
        console.error("Gagal menulis logs", error)
    }
}

export const sendResponse = (
  c: Context,
  statusCode: number,
  logStatus: 'success' | 'error',
  processName: string,
  logMessage: string,
  clientMessage: string,
  data?: any, 
  errorCode?: string 
) => {
  writeLogs({
    message: logMessage,
    status: logStatus,
    procces: processName,
    timestamp: new Date(),
  });

  const responseBody: any = {
    status: logStatus === 'success' ? 'success' : 'error',
    message: clientMessage,
  };

  if (errorCode) responseBody.code = errorCode;
  if (data) responseBody.data = data;

  return c.json(responseBody, statusCode as any);
};
