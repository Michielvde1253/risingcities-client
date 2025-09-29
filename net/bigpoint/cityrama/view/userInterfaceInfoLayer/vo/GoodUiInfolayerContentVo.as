package net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.util.LocaUtils;
   
   public class GoodUiInfolayerContentVo extends AbstractUIInfolayerContentVo
   {
      private var _data:ConfigGoodDTO;
      
      private var _productionBuildingLocaleIds:Vector.<String>;
      
      private var _consumerBuildingLocaleIds:Vector.<String>;
      
      private var _currentEventLocaleId:String;
      
      private var _locked:Boolean = false;
      
      public function GoodUiInfolayerContentVo(param1:uint, param2:Point, param3:ConfigGoodDTO, param4:String)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!(_loc6_ && Boolean(param2)))
         {
            this._data = param3;
            if(!(_loc6_ && Boolean(param2)))
            {
               this._currentEventLocaleId = param4;
               if(_loc5_ || Boolean(param3))
               {
                  this._productionBuildingLocaleIds = new Vector.<String>();
                  if(!_loc6_)
                  {
                     this._consumerBuildingLocaleIds = new Vector.<String>();
                     if(_loc5_ || Boolean(param3))
                     {
                     }
                  }
               }
            }
            super(param1,param2,"");
         }
      }
      
      override public function get headerString() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr120);
         }
         §§push(LocaUtils);
         §§push("rcl.citysquarequests.");
         if(!_loc2_)
         {
            §§push(§§pop() + this._currentEventLocaleId);
         }
         §§push("rcl.citysquarequests.");
         if(_loc1_)
         {
            §§push(this._currentEventLocaleId);
            if(_loc1_)
            {
               §§push(§§pop() + §§pop());
               if(!(_loc2_ && Boolean(this)))
               {
                  addr97:
                  §§push(".goods.goodname.");
                  if(_loc1_)
                  {
                     §§push(§§pop() + §§pop());
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(this.goodLocaleId);
                     }
                  }
                  §§push(§§pop() + §§pop());
               }
            }
            §§push(§§pop() + §§pop());
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr97);
               §§push(".capital");
            }
         }
         §§push(§§pop().getString(§§pop(),§§pop()));
         if(!(_loc2_ && Boolean(this)))
         {
            return §§pop();
         }
         addr120:
         §§push(this.goodType);
         if(!(_loc2_ && Boolean(this)))
         {
            if(§§pop() == ServerTagConstants.GOOD_EVENT)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§push(LocaUtils);
            §§push("rcl.goods.goodname");
            §§push("rcl.goods.goodname.");
            if(!_loc2_)
            {
               §§push(§§pop() + this.goodLocaleId);
               if(_loc1_)
               {
                  §§push(§§pop() + ".capital");
               }
            }
            §§push(§§pop().getString(§§pop(),§§pop()));
         }
         return §§pop();
      }
      
      public function get productionBuildingLocaleIds() : Vector.<String>
      {
         return this._productionBuildingLocaleIds;
      }
      
      public function get goodType() : String
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:ConfigTagDTO = null;
         var _loc1_:* = "";
         var _loc3_:int = 0;
         loop0:
         for each(_loc2_ in this._data.tagConfigs)
         {
            if(_loc7_)
            {
               §§push(_loc2_.tagName);
               loop1:
               do
               {
                  var _loc5_:* = §§pop();
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     §§push(ServerTagConstants.GOOD_SPECIAL);
                     if(!_loc6_)
                     {
                        §§push(_loc5_);
                        if(!_loc6_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc7_ || Boolean(_loc2_))
                              {
                              }
                              addr226:
                              switch(§§pop())
                              {
                                 case 0:
                                    §§push(ServerTagConstants.GOOD_SPECIAL);
                                    if(_loc7_)
                                    {
                                       return §§pop();
                                    }
                                    addr59:
                                    §§push(§§pop());
                                    if(_loc6_ && Boolean(_loc1_))
                                    {
                                       addr76:
                                       §§push(§§pop());
                                       if(!_loc7_)
                                       {
                                          break loop1;
                                       }
                                       _loc1_ = §§pop();
                                    }
                                    addr67:
                                    _loc1_ = §§pop();
                                    if(_loc6_)
                                    {
                                       break;
                                    }
                                    continue loop0;
                                    if(_loc7_ || Boolean(_loc3_))
                                    {
                                    }
                                    break;
                                 case 1:
                                    §§push(ServerTagConstants.GOOD_CONSTRUCTION);
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr59);
                                    }
                                    §§goto(addr67);
                                 case 2:
                                    §§push(ServerTagConstants.GOOD_NORMAL);
                                    if(!_loc6_)
                                    {
                                       §§goto(addr76);
                                    }
                                    break loop1;
                                 default:
                                    break;
                                 case 3:
                                    continue;
                              }
                              continue loop0;
                           }
                           §§push(ServerTagConstants.GOOD_CONSTRUCTION);
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              §§push(_loc5_);
                              if(_loc6_ && Boolean(_loc3_))
                              {
                              }
                              addr212:
                              if(§§pop() !== §§pop())
                              {
                                 §§push(4);
                              }
                              §§goto(addr226);
                           }
                           addr211:
                           §§goto(addr212);
                           §§push(_loc5_);
                           addr213:
                           §§push(3);
                           if(!(_loc6_ && Boolean(_loc1_)))
                           {
                              addr221:
                           }
                           §§goto(addr226);
                        }
                        if(§§pop() === §§pop())
                        {
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              §§push(1);
                              if(!(_loc7_ || Boolean(_loc2_)))
                              {
                                 addr201:
                              }
                           }
                           else
                           {
                              addr193:
                              §§push(2);
                              if(_loc7_ || Boolean(_loc3_))
                              {
                                 §§goto(addr201);
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerTagConstants.GOOD_NORMAL);
                           if(_loc7_)
                           {
                           }
                           §§goto(addr211);
                        }
                        §§goto(addr226);
                     }
                     §§push(_loc5_);
                     if(!_loc6_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc7_)
                           {
                              §§goto(addr193);
                           }
                           §§goto(addr226);
                        }
                        else
                        {
                           §§goto(addr211);
                           §§push(ServerTagConstants.GOOD_EVENT);
                        }
                        §§goto(addr213);
                     }
                     §§goto(addr212);
                  }
                  §§push(0);
                  if(_loc6_ && Boolean(_loc1_))
                  {
                     §§goto(addr221);
                  }
                  §§goto(addr226);
               }
               while(§§push(ServerTagConstants.GOOD_EVENT), _loc6_ && Boolean(_loc2_));
               
               return §§pop();
            }
         }
         return _loc1_;
      }
      
      public function get consumerBuildingLocaleIds() : Vector.<String>
      {
         return this._consumerBuildingLocaleIds;
      }
      
      public function get goodLocaleId() : String
      {
         return this._data.localeId;
      }
      
      public function get currentEventLocaleId() : String
      {
         return this._currentEventLocaleId;
      }
      
      public function set locked(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._locked = param1;
         }
      }
      
      public function get locked() : Boolean
      {
         return this._locked;
      }
   }
}

