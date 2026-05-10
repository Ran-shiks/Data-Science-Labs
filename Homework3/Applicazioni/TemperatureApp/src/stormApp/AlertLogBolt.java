package stormApp;

import java.io.BufferedWriter;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Map;

import org.apache.storm.task.OutputCollector;
import org.apache.storm.task.TopologyContext;
import org.apache.storm.topology.OutputFieldsDeclarer;
import org.apache.storm.topology.base.BaseRichBolt;
import org.apache.storm.tuple.Fields;
import org.apache.storm.tuple.Tuple;

public class AlertLogBolt extends BaseRichBolt{
	
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private BufferedWriter writer;

	@Override
	public void execute(Tuple arg0) {
		
		Long timestamp = arg0.getLong(0);
		String location = arg0.getString(1);
		Integer temperature = arg0.getInteger(2);
		
		String line = " - " + timestamp + " - " + location + " - " + temperature ;
		try {
			writer.write(line);
			writer.flush();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public void prepare(Map arg0, TopologyContext arg1, OutputCollector arg2) {
		
		try {
			writer = new BufferedWriter(new FileWriter("/home/studente/Desktop/log.txt",true));
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		
	}

	@Override
	public void declareOutputFields(OutputFieldsDeclarer arg0) {
		arg0.declare(new Fields("timestamp", "location", "temperature"));
		
	}

}
