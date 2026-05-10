package stormApp;

import org.apache.storm.Config;
import org.apache.storm.LocalCluster;
import org.apache.storm.StormSubmitter;
import org.apache.storm.topology.TopologyBuilder;

public class TemperatureTopology {

	public static void main(String[] args) throws Exception{
		// TODO Auto-generated method stub
		
		Config config = new Config();
		config.setDebug(false);
		
		TopologyBuilder builder = new TopologyBuilder();
		
		builder.setSpout("socketspout", new SocketSpout());
		builder.setBolt("samplingBolt", new SamplingBolt()).shuffleGrouping("socketspout");
		builder.setBolt("alertBolt", new AlertBolt()).shuffleGrouping("samplingBolt");
		builder.setBolt("alertLogBolt", new AlertLogBolt()).shuffleGrouping("alertBolt");
		
		//LocalCluster cluster = new LocalCluster();
		
		//cluster.submitTopology("StormTemperatureApp", config, builder.createTopology());
		
		//Thread.sleep(100000);
		
		//cluster.shutdown();
		
		StormSubmitter.submitTopology("StormTemperatureApp", config, builder.createTopology());

	}

}
