import pandas as pd
import datetime as dt

class csvProc:
    def __init__(self, path:str):
        self.path = path
        self.shape = None
        self.df = None
    
    def readCsv(self):
        df = pd.read_csv(self.path)
        self.df = df
        return df
    
    def antiNulls(self):
        self.df.dropna(inplace=True)
        return self.df
    
    def groupData(self):
        self.df["event_time"] = pd.to_datetime(self.df["event_time"])
        self.df["month"] = self.df["event_time"].dt.to_period("M").dt.to_timestamp()
        grouped = self.df.groupby(["country", "event_type", "month"]).size().reset_index(name="total_events")
        self.df = grouped
        return self.df
    
    def saveParquet(self):
        timestamp = dt.datetime.now().strftime("%Y%m%d_%H%M%S")
        filename = f"events_{timestamp}.parquet"
        self.df.to_parquet(filename, index=False)
        return filename

if __name__ == '__main__':
    ruta = "Semana 2/social_media_events.csv"
    processor = csvProc(path=ruta)
    
    processor.readCsv()
    processor.antiNulls()
    processor.groupData()
    saved_file = processor.saveParquet()
    
    print(f"Archivo guardado como: {saved_file}")