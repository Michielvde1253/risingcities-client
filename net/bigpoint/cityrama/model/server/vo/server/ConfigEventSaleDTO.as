package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigEventSaleDTO extends ConfigEventDTO
   {
      private var _listOfAffectedResources:Vector.<ConfigOutputDTO>;
      
      public function ConfigEventSaleDTO(param1:Object)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = null;
         if(!(_loc6_ && Boolean(param1)))
         {
            super(param1);
            if(_loc6_)
            {
            }
            §§goto(addr41);
         }
         this._listOfAffectedResources = new Vector.<ConfigOutputDTO>();
         addr41:
         for each(_loc2_ in param1.s)
         {
            if(_loc5_ || Boolean(this))
            {
               this._listOfAffectedResources.push(new ConfigOutputDTO(_loc2_));
            }
         }
      }
      
      public function get listOfAffectedResources() : Vector.<ConfigOutputDTO>
      {
         return this._listOfAffectedResources;
      }
   }
}

