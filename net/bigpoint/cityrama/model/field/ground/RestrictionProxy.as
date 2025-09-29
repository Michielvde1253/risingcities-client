package net.bigpoint.cityrama.model.field.ground
{
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IGameObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class RestrictionProxy extends Proxy
   {
      public static const NAME:String = "RestrictionProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "RestrictionProxy";
      }
      
      private var _configProxy:GameConfigProxy;
      
      private var _gridProxy:GridProxy;
      
      private var _restrictionGridVisibility:Boolean;
      
      private var _restrictionGridSource:Vector.<ConfigGroundRestrictionDTO>;
      
      private var _restrictionMatrix:Array;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _restrictionItem:IGameObjectVo;
      
      private var _ignoreStreets:Boolean;
      
      public function RestrictionProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr56);
         }
         this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         if(_loc4_ || Boolean(this))
         {
            addr56:
            this._gridProxy = facade.retrieveProxy(GridProxy.NAME) as GridProxy;
            if(!(_loc3_ && Boolean(param2)))
            {
               addr71:
               this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
            }
            return;
         }
         §§goto(addr71);
      }
      
      public function getWhiteListRestrictionsForItem(param1:ConfigPlayfieldItemDTO) : Vector.<ConfigGroundRestrictionDTO>
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc3_:ConfigGroundRestrictionDTO = null;
         var _loc4_:Number = NaN;
         var _loc5_:* = NaN;
         var _loc2_:Vector.<ConfigGroundRestrictionDTO> = new Vector.<ConfigGroundRestrictionDTO>();
         for each(_loc3_ in this._configProxy.config.restrictions)
         {
            if(!_loc13_)
            {
               var _loc8_:int = 0;
               if(_loc12_)
               {
                  var _loc9_:* = _loc3_.configTagIds;
                  if(!(_loc13_ && Boolean(this)))
                  {
                     for each(_loc4_ in _loc9_)
                     {
                        if(!(_loc12_ || Boolean(_loc3_)))
                        {
                           continue;
                        }
                     }
                     addr134:
                  }
                  while(true)
                  {
                     var _loc10_:int = 0;
                     if(_loc12_)
                     {
                        var _loc11_:* = param1.tagIds;
                        if(_loc12_)
                        {
                           for each(_loc10_ in _loc11_)
                           {
                              §§push(_loc10_);
                              if(!_loc13_)
                              {
                                 _loc5_ = §§pop();
                                 if(!(_loc13_ && Boolean(_loc2_)))
                                 {
                                    §§push(_loc4_);
                                 }
                              }
                              if(§§pop() != _loc5_)
                              {
                                 continue;
                              }
                              if(_loc13_)
                              {
                                 continue;
                              }
                           }
                           addr130:
                        }
                        while(true)
                        {
                           if(_loc3_.whiteList)
                           {
                              if(_loc12_ || Boolean(_loc2_))
                              {
                                 _loc2_.push(_loc3_);
                              }
                           }
                           §§goto(addr130);
                        }
                     }
                     §§goto(addr134);
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function getAllRestrictionsForItem(param1:ConfigPlayfieldItemDTO) : Vector.<ConfigGroundRestrictionDTO>
      {
         var _loc15_:Boolean = true;
         var _loc16_:Boolean = false;
         var _loc3_:ConfigGroundRestrictionDTO = null;
         var _loc4_:Number = NaN;
         var _loc5_:* = NaN;
         var _loc6_:ConfigGroundRestrictionDTO = null;
         var _loc7_:String = null;
         var _loc8_:ConfigGroundRestrictionDTO = null;
         var _loc2_:Vector.<ConfigGroundRestrictionDTO> = new Vector.<ConfigGroundRestrictionDTO>();
         var _loc9_:int = 0;
         var _loc10_:* = this._configProxy.config.restrictions;
         while(true)
         {
            §§push(§§hasnext(_loc10_,_loc9_));
            if(!(_loc16_ && Boolean(_loc2_)))
            {
               if(!§§pop())
               {
                  if(!(_loc16_ && Boolean(_loc3_)))
                  {
                     if(!(_loc16_ && Boolean(_loc2_)))
                     {
                        if(_loc15_)
                        {
                           if(_loc2_.length == 0)
                           {
                           }
                           §§goto(addr273);
                        }
                        _loc9_ = 0;
                     }
                     _loc10_ = param1.tags;
                     addr190:
                     if(!(_loc16_ && Boolean(param1)))
                     {
                        addr243:
                        §§push(§§hasnext(_loc10_,_loc9_));
                        break;
                     }
                     for each(_loc8_ in this._configProxy.config.restrictions)
                     {
                        if(!_loc16_)
                        {
                           if(_loc7_.indexOf(_loc8_.groundType) == -1)
                           {
                              continue;
                           }
                           if(_loc15_)
                           {
                              if(!_loc8_.whiteList)
                              {
                                 continue;
                              }
                           }
                        }
                        _loc6_ = new ConfigGroundRestrictionDTO({
                           "bw":true,
                           "gt":_loc8_.groundType
                        });
                     }
                     if(!(_loc16_ && Boolean(_loc3_)))
                     {
                        if(!_loc6_)
                        {
                           §§goto(addr243);
                        }
                     }
                  }
                  if(!(_loc16_ && Boolean(_loc2_)))
                  {
                     if(_loc6_)
                     {
                        if(_loc15_ || Boolean(_loc3_))
                        {
                        }
                     }
                     §§goto(addr273);
                  }
                  _loc2_.push(_loc6_);
                  addr273:
               }
               _loc3_ = §§nextvalue(_loc9_,_loc10_);
               if(_loc15_)
               {
                  if(_loc3_.playfieldId == this._playfieldProxy.config.id)
                  {
                     if(_loc15_ || Boolean(this))
                     {
                        var _loc11_:int = 0;
                        if(_loc15_)
                        {
                           var _loc12_:* = _loc3_.configTagIds;
                           if(_loc16_)
                           {
                           }
                           for each(_loc4_ in _loc12_)
                           {
                              if(_loc15_ || Boolean(this))
                              {
                                 var _loc13_:int = 0;
                                 if(_loc15_)
                                 {
                                    var _loc14_:* = param1.tagIds;
                                    if(_loc15_)
                                    {
                                       for each(_loc13_ in _loc14_)
                                       {
                                          §§push(_loc13_);
                                          if(!_loc16_)
                                          {
                                             _loc5_ = §§pop();
                                             if(_loc16_ && Boolean(this))
                                             {
                                                continue;
                                             }
                                             §§push(_loc4_);
                                          }
                                          if(§§pop() != _loc5_)
                                          {
                                             continue;
                                          }
                                          if(_loc16_)
                                          {
                                             continue;
                                          }
                                       }
                                       addr124:
                                    }
                                    while(true)
                                    {
                                       _loc2_.push(_loc3_);
                                       §§goto(addr124);
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               continue;
               return _loc2_;
            }
            break;
         }
         while(§§pop())
         {
            _loc7_ = §§nextvalue(_loc9_,_loc10_);
            §§goto(addr190);
         }
         §§goto(addr252);
      }
      
      public function positionPossible(param1:ConfigPlayfieldItemDTO) : Boolean
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc13_:* = 0;
         var _loc2_:Rectangle = this._gridProxy.selectedCuboid as Rectangle;
         var _loc3_:int = _loc2_.width * _loc2_.height;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(_loc14_)
         {
            if(this.getWhiteListRestrictionsForItem(param1).length > 0)
            {
               if(_loc14_ || Boolean(_loc2_))
               {
                  _loc4_ = true;
               }
            }
         }
         var _loc8_:int = _loc2_.x;
         loop0:
         while(true)
         {
            §§push(_loc8_);
            if(!(_loc15_ && Boolean(param1)))
            {
               loop1:
               while(§§pop() < _loc2_.x + _loc2_.width)
               {
                  §§push(int(_loc2_.y));
                  if(!(_loc14_ || Boolean(_loc2_)))
                  {
                     continue;
                  }
                  _loc13_ = §§pop();
                  if(_loc14_)
                  {
                     loop2:
                     while(true)
                     {
                        §§push(_loc13_);
                        if(!_loc14_)
                        {
                           break;
                        }
                        if(§§pop() >= _loc2_.y + _loc2_.height)
                        {
                           if(_loc15_ && Boolean(_loc3_))
                           {
                              continue loop0;
                           }
                        }
                        else
                        {
                           §§push(this._restrictionMatrix);
                           if(_loc14_)
                           {
                              §§push(§§pop() == null);
                              if(!_loc15_)
                              {
                                 §§push(!§§pop());
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc15_ && Boolean(_loc3_))
                                       {
                                       }
                                       addr236:
                                       var _loc9_:* = §§pop();
                                       var _loc10_:* = _loc6_ > 0;
                                       var _loc11_:* = _loc7_ == _loc3_;
                                       var _loc12_:* = _loc6_ == _loc3_;
                                       if(!_loc15_)
                                       {
                                          §§push(_loc4_);
                                          if(!(_loc15_ && Boolean(_loc3_)))
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc15_ && Boolean(_loc2_)))
                                                {
                                                   §§goto(addr499);
                                                }
                                                addr498:
                                                addr499:
                                                §§push(_loc11_);
                                                if(!(_loc15_ && Boolean(_loc3_)))
                                                {
                                                   §§push(§§pop());
                                                   if(_loc15_ && Boolean(_loc2_))
                                                   {
                                                   }
                                                   addr397:
                                                   §§push(§§pop());
                                                   if(!(_loc15_ && Boolean(_loc3_)))
                                                   {
                                                      addr405:
                                                      §§push(§§pop());
                                                      if(!(_loc15_ && Boolean(_loc2_)))
                                                      {
                                                         if(!§§pop())
                                                         {
                                                            if(!(_loc15_ && Boolean(param1)))
                                                            {
                                                               addr421:
                                                               §§pop();
                                                               if(_loc14_)
                                                               {
                                                               }
                                                               addr443:
                                                               §§push(false);
                                                               if(!(_loc15_ && Boolean(param1)))
                                                               {
                                                                  return §§pop();
                                                               }
                                                            }
                                                            §§goto(addr483);
                                                         }
                                                         addr435:
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc15_ && Boolean(this)))
                                                            {
                                                               §§goto(addr443);
                                                            }
                                                            else
                                                            {
                                                               addr468:
                                                               §§push(_loc10_);
                                                               if(_loc14_ || Boolean(_loc3_))
                                                               {
                                                                  §§goto(addr483);
                                                               }
                                                            }
                                                            §§goto(addr483);
                                                         }
                                                      }
                                                      addr462:
                                                      if(!§§pop())
                                                      {
                                                         if(_loc14_)
                                                         {
                                                            addr465:
                                                            §§pop();
                                                            if(_loc14_)
                                                            {
                                                               §§goto(addr468);
                                                            }
                                                         }
                                                         §§goto(addr483);
                                                      }
                                                   }
                                                   addr461:
                                                   §§goto(addr462);
                                                   §§push(§§pop());
                                                }
                                                return §§pop();
                                                §§push(true);
                                             }
                                             else
                                             {
                                                §§push(_loc12_);
                                                if(_loc14_)
                                                {
                                                   addr458:
                                                   §§push(§§pop());
                                                   if(!_loc15_)
                                                   {
                                                      §§goto(addr461);
                                                   }
                                                   §§goto(addr465);
                                                }
                                             }
                                             if(§§pop())
                                             {
                                                if(_loc14_ || Boolean(param1))
                                                {
                                                   addr494:
                                                   §§push(false);
                                                   if(!_loc15_)
                                                   {
                                                      §§goto(addr483);
                                                   }
                                                }
                                                §§goto(addr499);
                                             }
                                             §§goto(addr498);
                                          }
                                          §§push(§§pop());
                                          if(!_loc15_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc14_ || Boolean(_loc2_))
                                                {
                                                   §§pop();
                                                   if(!_loc15_)
                                                   {
                                                      §§push(_loc10_);
                                                      if(!_loc15_)
                                                      {
                                                         §§push(!§§pop());
                                                         if(_loc14_)
                                                         {
                                                         }
                                                         addr372:
                                                         §§push(§§pop());
                                                         if(!_loc15_)
                                                         {
                                                            addr375:
                                                            if(§§pop())
                                                            {
                                                               if(_loc14_)
                                                               {
                                                                  addr378:
                                                                  §§push(false);
                                                                  if(_loc15_ && Boolean(_loc2_))
                                                                  {
                                                                     §§goto(addr421);
                                                                  }
                                                               }
                                                               §§goto(addr468);
                                                            }
                                                            else
                                                            {
                                                               §§push(_loc9_);
                                                               if(_loc14_)
                                                               {
                                                                  §§goto(addr397);
                                                               }
                                                            }
                                                            §§goto(addr397);
                                                         }
                                                         §§goto(addr499);
                                                      }
                                                      addr427:
                                                      §§push(!§§pop());
                                                      if(_loc14_ || Boolean(_loc3_))
                                                      {
                                                         §§goto(addr435);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr458);
                                                      }
                                                   }
                                                   §§goto(addr494);
                                                }
                                                return §§pop();
                                             }
                                             if(§§pop())
                                             {
                                                if(!(_loc15_ && Boolean(_loc2_)))
                                                {
                                                   §§push(true);
                                                   if(!_loc15_)
                                                   {
                                                      return §§pop();
                                                   }
                                                }
                                                else
                                                {
                                                   §§goto(addr378);
                                                }
                                                addr483:
                                                §§push(§§pop());
                                                if(_loc15_)
                                                {
                                                }
                                                return §§pop();
                                             }
                                             §§push(_loc12_);
                                             if(_loc14_ || Boolean(_loc2_))
                                             {
                                                §§push(§§pop());
                                                if(_loc14_)
                                                {
                                                   §§push(§§pop());
                                                   if(!(_loc15_ && Boolean(this)))
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(_loc14_ || Boolean(this))
                                                         {
                                                            §§pop();
                                                            if(!(_loc15_ && Boolean(param1)))
                                                            {
                                                               §§push(_loc10_);
                                                               if(!(_loc15_ && Boolean(_loc2_)))
                                                               {
                                                                  §§goto(addr372);
                                                               }
                                                               §§goto(addr405);
                                                            }
                                                         }
                                                         §§goto(addr421);
                                                      }
                                                      §§goto(addr375);
                                                   }
                                                }
                                                §§goto(addr458);
                                             }
                                             §§goto(addr397);
                                             §§goto(addr397);
                                          }
                                          §§goto(addr405);
                                       }
                                       §§push(_loc11_);
                                       if(!_loc15_)
                                       {
                                          §§goto(addr427);
                                       }
                                       §§goto(addr397);
                                    }
                                 }
                                 §§pop();
                                 if(!_loc15_)
                                 {
                                    addr181:
                                    §§push(this._restrictionMatrix);
                                    if(_loc14_)
                                    {
                                       §§push(§§pop().length > 0);
                                       if(_loc14_ || Boolean(param1))
                                       {
                                       }
                                       §§goto(addr236);
                                    }
                                    while(true)
                                    {
                                       §§push(_loc8_);
                                       addr182:
                                       while(true)
                                       {
                                          if(§§pop()[§§pop()][_loc13_].normal)
                                          {
                                             if(_loc14_ || Boolean(_loc2_))
                                             {
                                                while(true)
                                                {
                                                   _loc5_++;
                                                   if(_loc15_)
                                                   {
                                                   }
                                                   break loop1;
                                                }
                                                addr194:
                                             }
                                          }
                                          addr197:
                                          while(true)
                                          {
                                             _loc13_++;
                                             if(!_loc14_)
                                             {
                                                break;
                                             }
                                             continue loop2;
                                          }
                                       }
                                    }
                                    addr181:
                                 }
                                 addr125:
                                 §§push(this._restrictionMatrix);
                                 if(!_loc15_)
                                 {
                                    §§push(_loc8_);
                                    if(_loc14_ || Boolean(this))
                                    {
                                       if(§§pop()[§§pop()][_loc13_].blacklist)
                                       {
                                          addr171:
                                          if(!(_loc15_ && Boolean(_loc2_)))
                                          {
                                             _loc6_++;
                                             if(!(_loc14_ || Boolean(_loc3_)))
                                             {
                                                continue loop0;
                                             }
                                          }
                                          while(true)
                                          {
                                             _loc7_++;
                                             if(_loc14_ || Boolean(_loc2_))
                                             {
                                                while(true)
                                                {
                                                   §§goto(addr181);
                                                }
                                                addr179:
                                             }
                                             §§goto(addr194);
                                          }
                                          addr171:
                                       }
                                    }
                                    while(true)
                                    {
                                       if(§§pop()[§§pop()][_loc13_].whitelist)
                                       {
                                          if(_loc14_)
                                          {
                                             §§goto(addr171);
                                          }
                                       }
                                       §§goto(addr179);
                                    }
                                    addr164:
                                 }
                              }
                              if(§§pop())
                              {
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    §§goto(addr125);
                                 }
                                 §§goto(addr171);
                              }
                              §§goto(addr197);
                           }
                           while(true)
                           {
                              §§push(_loc8_);
                              if(!_loc15_)
                              {
                                 §§goto(addr164);
                              }
                              §§goto(addr182);
                           }
                           addr161:
                        }
                        _loc8_++;
                        if(!_loc14_)
                        {
                           break loop1;
                        }
                        continue loop0;
                     }
                  }
                  while(true)
                  {
                     §§push(this._restrictionMatrix);
                     if(_loc14_)
                     {
                        §§goto(addr161);
                     }
                     §§goto(addr181);
                  }
               }
               §§push(_loc7_);
            }
            §§goto(addr236);
         }
      }
      
      public function get restrictionGridVisibility() : Boolean
      {
         return this._restrictionGridVisibility;
      }
      
      public function set restrictionGridVisibility(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._restrictionGridVisibility = param1;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr41);
         }
         sendNotification(ApplicationNotificationConstants.RESTRICTION_GRID_VISIBILITY_CHANGED);
         addr41:
      }
      
      public function get restrictionGridSource() : Vector.<ConfigGroundRestrictionDTO>
      {
         return this._restrictionGridSource;
      }
      
      public function set restrictionGridSource(param1:Vector.<ConfigGroundRestrictionDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._restrictionGridSource = param1;
            if(_loc2_)
            {
            }
            §§goto(addr37);
         }
         this._ignoreStreets = false;
         if(_loc2_)
         {
            §§goto(addr37);
         }
         addr37:
         sendNotification(ApplicationNotificationConstants.RESTRICTION_GRID_NEW_SOURCE);
      }
      
      public function setRestrictionGridSource(param1:Vector.<ConfigGroundRestrictionDTO>, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            this._restrictionGridSource = param1;
            if(_loc3_)
            {
               this._ignoreStreets = param2;
               if(_loc3_)
               {
                  sendNotification(ApplicationNotificationConstants.RESTRICTION_GRID_NEW_SOURCE);
               }
            }
         }
      }
      
      public function get restrictionMatrix() : Array
      {
         return this._restrictionMatrix;
      }
      
      public function set restrictionMatrix(param1:Array) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._restrictionMatrix = param1;
         }
      }
      
      public function get restrictionItem() : IGameObjectVo
      {
         return this._restrictionItem;
      }
      
      public function set restrictionItem(param1:IGameObjectVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._restrictionItem = param1;
         }
      }
      
      public function get ignoreStreets() : Boolean
      {
         return this._ignoreStreets;
      }
   }
}

