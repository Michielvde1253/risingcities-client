package net.bigpoint.cityrama.model.good.vo
{
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   
   public class GoodObjectVo
   {
      private var _configGood:ConfigGoodDTO;
      
      private var _playerStock:int = 0;
      
      private var _producer:Vector.<ConfigPlayfieldItemDTO>;
      
      private var _consumer:Vector.<ConfigPlayfieldItemDTO>;
      
      public function GoodObjectVo(param1:ConfigGoodDTO)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super();
            if(_loc3_)
            {
            }
            §§goto(addr31);
         }
         this._configGood = param1;
         if(_loc2_)
         {
            addr31:
            this._producer = new Vector.<ConfigPlayfieldItemDTO>();
            if(!_loc3_)
            {
               addr39:
               this._consumer = new Vector.<ConfigPlayfieldItemDTO>();
            }
            return;
         }
         §§goto(addr39);
      }
      
      private static function sortConsumerOrProducerVector(param1:ConfigPlayfieldItemDTO, param2:ConfigPlayfieldItemDTO) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            §§push(param1.localeId);
            if(!_loc4_)
            {
               §§push(param2.localeId);
               if(!_loc4_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(1);
                        if(!_loc4_)
                        {
                           return §§pop();
                        }
                        §§goto(addr71);
                     }
                  }
                  else
                  {
                     §§push(param1.localeId);
                  }
                  §§goto(addr73);
               }
               §§goto(addr60);
            }
            addr60:
            if(§§pop() < §§pop())
            {
               if(_loc3_ || Boolean(param2))
               {
               }
               §§goto(addr73);
            }
            addr73:
            return 0;
            §§push(param2.localeId);
         }
         §§push(-1);
         if(!_loc4_)
         {
            addr71:
            return §§pop();
         }
         §§goto(addr73);
      }
      
      public function get config() : ConfigGoodDTO
      {
         return this._configGood;
      }
      
      public function get playerStock() : int
      {
         return this._playerStock;
      }
      
      public function get gfxId() : int
      {
         return this._configGood.gfxId;
      }
      
      public function get localeId() : String
      {
         return this._configGood.localeId;
      }
      
      public function get userlevelIdRequired() : int
      {
         return this._configGood.levelId;
      }
      
      public function set playerStock(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._playerStock = param1;
         }
      }
      
      public function get userLevelRequired() : int
      {
         return this._configGood.userLevelRequired;
      }
      
      public function get producer() : Vector.<ConfigPlayfieldItemDTO>
      {
         return this._producer;
      }
      
      public function set producer(param1:Vector.<ConfigPlayfieldItemDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._producer = param1;
            if(_loc3_)
            {
            }
            §§goto(addr29);
         }
         this._producer.sort(sortConsumerOrProducerVector);
         addr29:
      }
      
      public function get consumer() : Vector.<ConfigPlayfieldItemDTO>
      {
         return this._consumer;
      }
      
      public function set consumer(param1:Vector.<ConfigPlayfieldItemDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._consumer = param1;
            if(_loc2_)
            {
            }
            §§goto(addr24);
         }
         this._consumer.sort(sortConsumerOrProducerVector);
         addr24:
      }
      
      public function get groupType() : String
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ConfigTagDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._configGood.tagConfigs;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!_loc5_)
               {
                  §§push(_loc1_.tagName);
                  if(!_loc5_)
                  {
                     §§push(ServerTagConstants.GOOD_CONSTRUCTION);
                     if(!_loc5_)
                     {
                        §§push(§§pop() == §§pop());
                        if(!_loc4_)
                        {
                           §§pop();
                           if(_loc4_ || _loc3_)
                           {
                              §§push(_loc1_.tagName);
                              if(_loc4_ || Boolean(_loc1_))
                              {
                              }
                              §§goto(addr96);
                           }
                        }
                        if(!§§pop())
                        {
                           if(_loc4_ || _loc3_)
                           {
                           }
                        }
                        addr86:
                        if(§§pop())
                        {
                           if(!(_loc5_ && _loc3_))
                           {
                              break;
                           }
                        }
                        continue;
                        break;
                     }
                     addr85:
                     §§goto(addr86);
                     §§push(§§pop() == §§pop());
                  }
                  §§goto(addr85);
                  §§push(ServerTagConstants.GOOD_NORMAL);
               }
               break;
            }
            return null;
         }
         addr96:
         _loc1_.tagName;
         return §§pop();
      }
      
      public function get isEventGood() : Boolean
      {
         return this.config.isEventGood;
      }
   }
}

