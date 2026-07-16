package tour.analysis.dwd;

import org.apache.hadoop.hive.ql.exec.UDFArgumentException;
import org.apache.hadoop.hive.ql.metadata.HiveException;
import org.apache.hadoop.hive.ql.udf.generic.GenericUDF;
import org.apache.hadoop.hive.serde2.objectinspector.ObjectInspector;
import org.apache.hadoop.hive.serde2.objectinspector.primitive.PrimitiveObjectInspectorFactory;


import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.Set;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.Set;

/**
 * @author ：庄斌裕
 * @version ：1.0.0
 * @date ：2024/7/15 11:11
 */
public class DeleNull extends GenericUDF {

    @Override
    public ObjectInspector initialize(ObjectInspector[] objectInspectors) throws UDFArgumentException {
        if (objectInspectors.length == 0) {
            throw new UDFArgumentException("0");
        }

        // 返回输出的ObjectInspector，这里我们返回字符串类型
        return PrimitiveObjectInspectorFactory.javaStringObjectInspector;
    }

    @Override
    public Object evaluate(DeferredObject[] deferredObjects) throws HiveException {
        for(DeferredObject deferredObject : deferredObjects) {
            if (deferredObject.get() == null) {
                return null;
            }
            // 可以添加更多类型检查，如Integer, Double等
        }
        return "NOT NULL";
    }

    @Override
    public String getDisplayString(String[] strings) {
        return "DeleNull(" + strings[0] + ")";
    }

    public static void main(String[] args) throws HiveException {
        DeleNull deleNull = new DeleNull();
        DeferredObject[] deferredObjects = new DeferredObject[1];


        System.out.println(deleNull.evaluate(null));
    }
}

