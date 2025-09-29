package net.bigpoint.cityrama.model.server.vo.server
{
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.server.interfaces.ILoggableObject;
   
   public class DecorationVo implements ILoggableObject
   {
      private var _dto:DecorationDTO;
      
      private var _config:ConfigPlayfieldItemDTO;
      
      public function DecorationVo(param1:Object, param2:ConfigPlayfieldItemDTO)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            super();
            if(_loc3_ && Boolean(param2))
            {
            }
            addr70:
            this._config = param2;
            return;
            addr57:
         }
         if(param1 is DecorationDTO)
         {
            if(_loc4_)
            {
               this._dto = param1 as DecorationDTO;
               if(_loc4_)
               {
                  §§goto(addr57);
               }
            }
            §§goto(addr70);
         }
         else
         {
            this._dto = new DecorationDTO(param1);
            if(_loc4_ || _loc3_)
            {
               §§goto(addr70);
            }
         }
         §§goto(addr70);
      }
      
      public function get id() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._dto);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || _loc2_)
                  {
                  }
               }
               §§push(this._dto);
            }
            return §§pop().id;
         }
         throw new RamaCityError("Decoration dto is null");
      }
      
      public function get configId() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.config);
            if(!(_loc1_ && Boolean(this)))
            {
               if(§§pop() == null)
               {
                  if(!_loc1_)
                  {
                     §§push(§§findproperty(RamaCityError));
                     §§push("Decoration config is null dto id: ");
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push(§§pop() + this._dto.id);
                     }
                     throw new §§pop().RamaCityError(§§pop());
                  }
               }
            }
            §§goto(addr60);
         }
         addr60:
         this.config;
         return §§pop().id;
      }
      
      public function log(param1:int, param2:int) : void
      {
      }
      
      public function get dto() : DecorationDTO
      {
         return this._dto;
      }
      
      public function set dto(param1:DecorationDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._dto = param1;
         }
      }
      
      public function get config() : ConfigPlayfieldItemDTO
      {
         return this._config;
      }
      
      public function set config(param1:ConfigPlayfieldItemDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._config = param1;
            if(!(_loc2_ && _loc2_))
            {
               if(this.config.id != this.dto.configId)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§push(§§findproperty(RamaCityError));
            §§push("Config does not match id, object broken? ");
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() + this);
               if(_loc2_ && Boolean(param1))
               {
               }
               §§goto(addr99);
            }
            §§push(" uocid:");
            if(!_loc2_)
            {
               §§push(§§pop() + §§pop());
               if(_loc3_)
               {
                  §§push(this.dto.configId);
                  if(!_loc2_)
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(" cid:");
                     }
                  }
               }
               §§goto(addr99);
            }
            §§push(§§pop() + §§pop());
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr99);
            }
            addr99:
            throw new §§pop().RamaCityError(§§pop() + this.config.id);
         }
      }
   }
}

