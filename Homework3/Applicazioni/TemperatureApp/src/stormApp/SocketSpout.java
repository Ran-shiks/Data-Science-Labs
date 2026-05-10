package stormApp;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.Socket;
import java.util.Map;

import org.apache.storm.spout.SpoutOutputCollector;
import org.apache.storm.task.TopologyContext;
import org.apache.storm.topology.OutputFieldsDeclarer;
import org.apache.storm.topology.base.BaseRichSpout;
import org.apache.storm.tuple.Fields;
import org.apache.storm.tuple.Values;

public class SocketSpout extends BaseRichSpout{
	
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private SpoutOutputCollector collector;
	private BufferedReader b;

	@Override
	public void nextTuple(){
		// TODO Auto-generated method stub

		String line = null;
		try {
			line = b.readLine();
			
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		String[] token = line.split("\\s+");
		
		int id = Integer.parseInt(token[5]);
		String location = token[6];
		int temp = Integer.parseInt(token[8]);
		
		collector.emit(new Values(id, location,temp));
		
	}

	@Override
	public void open(Map arg0, TopologyContext arg1, SpoutOutputCollector arg2) {
		// TODO Auto-generated method stub
		
		this.collector = arg2;
		
			Socket s;
			try {
				s = new Socket("localhost",7777);
				this.b = new BufferedReader(new InputStreamReader(s.getInputStream()));
				
				
			} catch (IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

		
		
	}

	@Override
	public void declareOutputFields(OutputFieldsDeclarer arg0) {
		// TODO Auto-generated method stub
		arg0.declare(new Fields("ID", "location", "temperature"));
	}

}
