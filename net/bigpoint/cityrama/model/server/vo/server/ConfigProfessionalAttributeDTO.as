package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigProfessionalAttributeDTO
   {
      private var _id:Number;
      
      private var _attributeType:String;
      
      private var _attributeThresholds:Vector.<ConfigProfessionalAttributeThresholdDTO>;
      
      private var _maxCap:int;
      
      public function ConfigProfessionalAttributeDTO(param1:Object)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = null;
         if(_loc5_)
         {
            super();
            if(_loc5_)
            {
               this._id = param1.cpai;
               if(!_loc6_)
               {
                  this._attributeType = param1.cat;
                  if(_loc5_)
                  {
                  }
                  addr52:
                  this._attributeThresholds = new Vector.<ConfigProfessionalAttributeThresholdDTO>();
               }
               §§goto(addr58);
            }
         }
         this._maxCap = param1.max;
         if(!(_loc6_ && Boolean(param1)))
         {
            §§goto(addr52);
         }
         addr58:
         for each(_loc2_ in param1.ats)
         {
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               this._attributeThresholds.push(new ConfigProfessionalAttributeThresholdDTO(_loc2_));
            }
         }
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function get attributeType() : String
      {
         return this._attributeType;
      }
      
      public function get attributeThresholds() : Vector.<ConfigProfessionalAttributeThresholdDTO>
      {
         return this._attributeThresholds;
      }
      
      public function get maxCap() : int
      {
         return this._maxCap;
      }
   }
}

