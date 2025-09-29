package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigProfessionalAttributeThresholdDTO
   {
      private var _thresholdId:Number;
      
      private var _configProfAttributeId:Number;
      
      private var _type:String;
      
      private var _threshold:int;
      
      private var _value:Number;
      
      private var _optionalConfigId:Number;
      
      public function ConfigProfessionalAttributeThresholdDTO(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super();
            if(_loc3_)
            {
               this._thresholdId = param1.tid;
               if(!_loc2_)
               {
                  this._configProfAttributeId = param1.cpai;
                  if(!_loc2_)
                  {
                     this._type = param1.tt;
                     if(_loc3_)
                     {
                        this._threshold = param1.t;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               this._value = param1.m;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr78);
            }
         }
         this._optionalConfigId = param1.cid;
         addr78:
      }
      
      public function get copy() : ConfigProfessionalAttributeThresholdDTO
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Object = new Object();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.tid = this._thresholdId;
            if(_loc2_ || _loc3_)
            {
               _loc1_.cpai = this._configProfAttributeId;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr92);
            }
            _loc1_.t = this._threshold;
            §§goto(addr64);
         }
         _loc1_.tt = this._type;
         if(!(_loc3_ && _loc3_))
         {
            addr64:
            if(!(_loc3_ && _loc2_))
            {
               addr82:
               _loc1_.m = this._value;
               if(_loc3_)
               {
               }
               §§goto(addr92);
            }
            _loc1_.cid = this._optionalConfigId;
            addr92:
            return new ConfigProfessionalAttributeThresholdDTO(_loc1_);
         }
         §§goto(addr82);
      }
      
      public function get thresholdId() : Number
      {
         return this._thresholdId;
      }
      
      public function get configProfAttributeId() : Number
      {
         return this._configProfAttributeId;
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function get threshold() : int
      {
         return this._threshold;
      }
      
      public function get value() : Number
      {
         return this._value;
      }
      
      public function get optionalConfigId() : Number
      {
         return this._optionalConfigId;
      }
   }
}

