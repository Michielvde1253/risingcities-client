package net.bigpoint.cityrama.model.urbies
{
   import net.bigpoint.cityrama.model.urbies.vo.UrbieLifeConfigVo;
   import net.bigpoint.util.DebugLayer;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PreSpawnProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "PreSpawnProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "PreSpawnProxy";
      }
      
      public function PreSpawnProxy(param1:Object = null)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super(NAME,new Vector.<UrbieLifeConfigVo>());
         }
      }
      
      private function get que() : Vector.<UrbieLifeConfigVo>
      {
         return super.data as Vector.<UrbieLifeConfigVo>;
      }
      
      public function get queLength() : int
      {
         return this.que.length;
      }
      
      public function addUrbie(param1:UrbieLifeConfigVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            §§push(DebugLayer.instance);
            §§push("{\"header\":\"");
            if(_loc2_)
            {
               §§push(§§pop() + NAME);
               if(!_loc3_)
               {
                  §§push("addUrbie");
                  if(!_loc3_)
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  addr66:
                  §§pop().track(§§pop() + §§pop(),3);
                  §§goto(addr65);
               }
               §§push("\",\"message\":");
               if(!_loc3_)
               {
                  §§push(§§pop() + §§pop());
                  if(_loc2_)
                  {
                  }
                  addr64:
                  §§push("}");
               }
               addr65:
               if(_loc3_ && Boolean(param1))
               {
               }
               return;
            }
            §§push(§§pop() + param1);
            if(_loc2_)
            {
               §§goto(addr64);
            }
            §§goto(addr66);
         }
         this.que.push(param1);
         §§goto(addr66);
      }
      
      public function nextUrbie() : UrbieLifeConfigVo
      {
         return this.que.shift();
      }
   }
}

