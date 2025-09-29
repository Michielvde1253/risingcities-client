package net.bigpoint.cityrama.view.common.components
{
   import mx.core.IVisualElement;
   import net.bigpoint.cityrama.view.common.interfaces.ISeparatorReceiver;
   import spark.components.List;
   
   public class SeparatorList extends List
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _skinParts = {
            "dataGroup":false,
            "scroller":false,
            "dropIndicator":false
         };
      }
      
      public function SeparatorList()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function updateRenderer(param1:IVisualElement, param2:int, param3:Object) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param1))
         {
            super.updateRenderer(param1,param2,param3);
            if(_loc4_)
            {
            }
            §§goto(addr52);
         }
         if(param1 is ISeparatorReceiver)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               (param1 as ISeparatorReceiver).showSeparator = this.showSeparatorInList(param2);
            }
         }
         addr52:
      }
      
      private function showSeparatorInList(param1:int) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(dataProvider)
            {
               if(_loc2_)
               {
                  if(dataProvider.length > 1)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr56:
               §§push(true);
               if(_loc2_ || _loc2_)
               {
                  return §§pop();
               }
               §§goto(addr66);
            }
            addr65:
            addr66:
            return §§pop();
            §§push(false);
         }
         if(param1 == dataProvider.length - 1)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr56);
            }
            §§goto(addr66);
         }
         §§goto(addr65);
      }
   }
}

