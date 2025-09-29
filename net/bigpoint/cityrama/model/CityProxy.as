package net.bigpoint.cityrama.model
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.server.vo.server.CinemaDTO;
   import net.bigpoint.cityrama.model.server.vo.server.CityDTO;
   import net.bigpoint.cityrama.model.server.vo.server.CityWheelDTO;
   import net.bigpoint.cityrama.model.server.vo.server.CityWheelRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CityProxy extends Proxy
   {
      public static const NAME:String = "CityProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "CityProxy";
      }
      
      private var _city:CityDTO;
      
      public function CityProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            super(param1,param2);
         }
      }
      
      private static function buildWheelModel(param1:CityWheelDTO, param2:GameConfigProxy) : CityWheelDTO
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:CityWheelRewardDTO = null;
         var _loc4_:int = 0;
         var _loc5_:* = param1.lottery;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc5_,_loc4_));
            if(!_loc6_)
            {
               if(!§§pop())
               {
                  if(_loc7_)
                  {
                     if(_loc7_)
                     {
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           _loc4_ = 0;
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              _loc5_ = param1.drawnRewards;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc5_,_loc4_));
                                 break loop0;
                              }
                           }
                        }
                        §§goto(addr108);
                     }
                     §§goto(addr96);
                  }
                  addr96:
                  if(!_loc6_)
                  {
                     param1.drawnbuff = param2.config.configCityWheelDTO.wheelBuffs[param1.drawnbuffId];
                  }
                  addr108:
               }
               _loc3_ = §§nextvalue(_loc4_,_loc5_);
               if(!_loc6_)
               {
                  addConfigsToRewardDTOs(_loc3_,param2);
               }
               continue;
               return param1;
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc3_ = §§nextvalue(_loc4_,_loc5_);
               if(_loc7_)
               {
                  addConfigsToRewardDTOs(_loc3_,param2);
               }
               continue;
            }
            §§goto(addr95);
         }
      }
      
      private static function addConfigsToRewardDTOs(param1:CityWheelRewardDTO, param2:GameConfigProxy) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            if(param2.config.tags[param1.rewardTypeTagId] as ConfigTagDTO != null)
            {
               if(_loc4_ || Boolean(_loc3_))
               {
                  param1.rewardType = (param2.config.tags[param1.rewardTypeTagId] as ConfigTagDTO).tagName;
                  if(_loc5_ && Boolean(param2))
                  {
                  }
               }
            }
            else
            {
               param1.rewardType = ServerTagConstants.WHEEL_REWARD_JACKPOT;
            }
            var _loc3_:* = param1.type;
            if(_loc4_)
            {
               §§push(ServerOutputConstants.ASSIST);
               if(_loc4_ || Boolean(_loc3_))
               {
                  if(§§pop() === _loc3_)
                  {
                     if(!(_loc5_ && Boolean(param2)))
                     {
                        §§push(0);
                        if(!(_loc4_ || Boolean(_loc3_)))
                        {
                           addr204:
                        }
                     }
                     else
                     {
                        addr259:
                        §§push(4);
                        if(!_loc4_)
                        {
                           addr275:
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerOutputConstants.GOOD);
                     if(!_loc5_)
                     {
                        if(§§pop() === _loc3_)
                        {
                           if(!_loc5_)
                           {
                              §§push(1);
                              if(_loc4_)
                              {
                                 §§goto(addr204);
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerOutputConstants.IMPROVEMENT);
                           if(_loc4_)
                           {
                              if(§§pop() === _loc3_)
                              {
                                 if(_loc5_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§push(ServerOutputConstants.RESOURCE);
                                 if(_loc4_)
                                 {
                                 }
                                 addr243:
                                 if(§§pop() === _loc3_)
                                 {
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       §§goto(addr259);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerOutputConstants.TAG);
                                 }
                              }
                           }
                        }
                        addr267:
                        §§push(5);
                        if(!(_loc5_ && Boolean(param2)))
                        {
                           §§goto(addr275);
                        }
                     }
                     addr265:
                     if(§§pop() === _loc3_)
                     {
                        §§goto(addr267);
                     }
                     else
                     {
                        §§push(6);
                     }
                  }
                  §§goto(addr280);
               }
               if(§§pop() === _loc3_)
               {
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§push(3);
                     if(_loc5_)
                     {
                     }
                  }
                  §§goto(addr280);
               }
               else
               {
                  §§push(ServerOutputConstants.PERMISSION);
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§goto(addr243);
                  }
                  §§goto(addr265);
               }
            }
            §§push(2);
            if(_loc5_)
            {
            }
            addr280:
            switch(§§pop())
            {
               case 0:
                  param1.assistConfig = param2.config.assists[param1.configId];
                  if(_loc4_ || Boolean(param2))
                  {
                     break;
                  }
                  addr141:
                  break;
               case 1:
                  param1.goodConfig = param2.config.goods[param1.configId];
                  if(_loc5_ && Boolean(param1))
                  {
                  }
                  break;
               case 2:
                  param1.improvementConfig = param2.config.improvements[param1.configId];
                  if(_loc4_)
                  {
                     break;
                  }
                  addr118:
                  break;
               case 3:
                  param1.resourceConfig = param2.config.resources[param1.configId];
                  if(_loc4_ || CityProxy)
                  {
                     §§goto(addr118);
                  }
                  break;
               case 4:
                  param1.playfieldItemConfig = getConfigPlayfieldItemByPermissionId(param1.configId,param2);
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§goto(addr141);
                  }
                  break;
               case 5:
                  param1.tagConfig = param2.config.tags[param1.configId];
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     break;
                  }
            }
            return;
            addr55:
         }
         §§goto(addr55);
      }
      
      private static function getConfigPlayfieldItemByPermissionId(param1:Number, param2:GameConfigProxy) : ConfigPlayfieldItemDTO
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigPlayfieldItemDTO = null;
         if(!(_loc7_ && Boolean(param2)))
         {
            if(!param2)
            {
            }
            §§goto(addr97);
         }
         var _loc4_:int = 0;
         var _loc5_:* = param2.config.items;
         while(true)
         {
            for each(_loc3_ in _loc5_)
            {
               if(_loc7_)
               {
                  continue;
               }
               §§push(_loc3_.permissionConfigId == param1);
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  if(§§pop())
                  {
                     if(_loc6_ || CityProxy)
                     {
                        §§pop();
                        if(!_loc7_)
                        {
                           §§push(_loc3_.isUpgrade);
                           if(_loc6_ || Boolean(_loc3_))
                           {
                           }
                        }
                        break;
                     }
                  }
                  addr88:
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        break;
                     }
                  }
                  continue;
               }
               §§goto(addr88);
               §§push(!§§pop());
            }
            addr97:
            return null;
         }
         return _loc3_;
      }
      
      public function get city() : CityDTO
      {
         return this._city;
      }
      
      public function set city(param1:CityDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(param1,this._city))
            {
               if(_loc2_ || _loc2_)
               {
                  this._city = param1;
                  if(_loc2_ || _loc3_)
                  {
                     §§push(this._city);
                     if(!_loc3_)
                     {
                        addr76:
                        if(§§pop().cityWheel != null)
                        {
                           if(_loc2_ || _loc2_)
                           {
                           }
                           addr94:
                           §§push(this._city);
                        }
                        sendNotification(ApplicationNotificationConstants.CITY_DATA_CHANGED);
                        if(_loc2_ || _loc2_)
                        {
                           §§goto(addr94);
                        }
                        addr105:
                        sendNotification(ApplicationNotificationConstants.CINEMA_DATA_CHANGED);
                     }
                     if(§§pop().cinema)
                     {
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§goto(addr105);
                        }
                     }
                  }
               }
               this.updateWheel(this._city.cityWheel);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr76);
               }
            }
         }
      }
      
      public function updateCinema(param1:CinemaDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(!RandomUtilities.isEqual(this._city.cinema,param1))
            {
               if(!(_loc2_ && _loc3_))
               {
                  this._city.cinema = param1;
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     sendNotification(ApplicationNotificationConstants.CINEMA_DATA_CHANGED);
                  }
               }
            }
         }
      }
      
      public function updateWheel(param1:CityWheelDTO) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:CityWheelDTO = this.city.cityWheel;
         if(!_loc3_)
         {
            §§push(this.city);
            if(_loc4_)
            {
               §§pop().cityWheel = buildWheelModel(param1,facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§push(RandomUtilities.isEqual(_loc2_,this.city.cityWheel));
                  if(!_loc3_)
                  {
                     if(!§§pop())
                     {
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr130);
                  }
                  addr90:
                  §§pop();
                  if(_loc4_)
                  {
                     addr99:
                     if(Boolean(this.city.cityWheel.drawnRewards.length))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                        addr125:
                     }
                     else
                     {
                        sendNotification(ApplicationNotificationConstants.CITY_WHEEL_DATA_CHANGED);
                     }
                     §§goto(addr130);
                  }
               }
               sendNotification(ApplicationNotificationConstants.CITY_WHEEL_REWARD_READY);
               if(_loc4_ || Boolean(param1))
               {
                  §§goto(addr125);
               }
               addr130:
               return;
            }
            addr69:
            §§push(§§pop().cityWheel);
            if(_loc4_ || Boolean(param1))
            {
               §§push(Boolean(§§pop().drawnRewards));
               if(_loc4_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr99);
               }
               §§goto(addr90);
            }
            §§goto(addr99);
         }
         §§push(this.city);
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr69);
         }
         §§goto(addr99);
      }
   }
}

