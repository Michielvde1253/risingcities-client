package net.bigpoint.cityrama.model.server.vo.server
{
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   
   public class ConfigCityWheelBuffDTO
   {
      private var _id:Number;
      
      private var _gfxId:Number;
      
      private var _localeId:String;
      
      private var _specialOutput:ConfigOutputDTO;
      
      public function ConfigCityWheelBuffDTO(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super();
            if(_loc3_)
            {
               this._id = param1.i;
               if(_loc3_)
               {
               }
               §§goto(addr46);
            }
         }
         this._gfxId = param1.g;
         if(_loc3_)
         {
            addr46:
            this._localeId = param1.l;
            if(!_loc2_)
            {
               if(param1.o)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     addr62:
                     this._specialOutput = new ConfigOutputDTO(param1.o);
                  }
               }
            }
            return;
         }
         §§goto(addr62);
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function get gfxId() : Number
      {
         return this._gfxId;
      }
      
      public function get localeId() : String
      {
         return this._localeId;
      }
      
      public function get specialOutput() : ConfigOutputDTO
      {
         return this._specialOutput;
      }
      
      public function get isMultiplier() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            addr68:
            §§push(this._specialOutput);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  addr86:
                  if(this._specialOutput.tagConfig.tagName == ServerTagConstants.WHEEL_BUFF_MULTI)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(true);
                        if(!_loc1_)
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr105);
                  }
               }
               addr104:
               addr105:
               return §§pop();
               §§push(false);
            }
            §§push(§§pop().tagConfig);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§goto(addr86);
                  }
               }
               §§goto(addr104);
            }
            §§goto(addr86);
         }
         §§push(this._specialOutput);
         if(_loc2_ || _loc1_)
         {
            §§push(§§pop().type);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(ServerOutputConstants.TAG);
               if(_loc2_ || _loc1_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc2_)
                     {
                        §§push(this._specialOutput);
                        if(!_loc1_)
                        {
                           §§goto(addr68);
                        }
                     }
                  }
                  §§goto(addr104);
               }
            }
         }
         §§goto(addr86);
      }
      
      public function get multiplier() : uint
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this.isMultiplier)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            return 1;
         }
         return this._specialOutput.outputAmount;
      }
      
      public function get isJackpot() : Boolean
      {
         return this._gfxId == 14;
      }
   }
}

