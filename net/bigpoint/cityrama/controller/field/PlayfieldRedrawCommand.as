package net.bigpoint.cityrama.controller.field
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BoulderVo;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.DecorationVo;
   import net.bigpoint.cityrama.model.server.vo.server.GroundDTO;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldRedrawCommand extends SimpleCommand
   {
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _boulderCache:Vector.<BoulderVo>;
      
      private var _buildingCache:Vector.<BuildingDTO>;
      
      private var _groundCache:Vector.<GroundDTO>;
      
      private var _decoCache:Vector.<DecorationVo>;
      
      private var _serverComProxy:ServerCommunicationProxy;
      
      private var _iterationSize:Number;
      
      public function PlayfieldRedrawCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this._boulderCache = new Vector.<BoulderVo>(0);
            if(_loc1_)
            {
               this._buildingCache = new Vector.<BuildingDTO>(0);
               if(!(_loc2_ && _loc2_))
               {
                  this._groundCache = new Vector.<GroundDTO>(0);
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr84:
                  super();
               }
            }
            this._decoCache = new Vector.<DecorationVo>(0);
            if(!_loc2_)
            {
               §§goto(addr84);
            }
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:BuildingDTO = null;
         var _loc3_:GroundDTO = null;
         var _loc4_:DecorationVo = null;
         var _loc5_:BoulderVo = null;
         if(_loc8_ || Boolean(this))
         {
            this._serverComProxy = facade.retrieveProxy(ServerCommunicationProxy.NAME) as ServerCommunicationProxy;
            if(_loc8_)
            {
               this._serverComProxy.startServerSpool();
               if(_loc8_)
               {
               }
               addr72:
               if(!facade.hasProxy(PathWalkProxy.NAME))
               {
                  if(!(_loc9_ && Boolean(this)))
                  {
                     addr84:
                     facade.registerProxy(new PathWalkProxy());
                  }
               }
               var _loc6_:* = 0;
               var _loc7_:* = this._playfieldProxy.playfieldDTO.buildings;
               loop0:
               while(true)
               {
                  §§push(§§hasnext(_loc7_,_loc6_));
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     if(§§pop())
                     {
                        _loc2_ = §§nextvalue(_loc6_,_loc7_);
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           this._buildingCache.push(_loc2_);
                        }
                        continue;
                     }
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        if(!_loc9_)
                        {
                           if(_loc8_)
                           {
                              addr256:
                              §§push(0);
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 _loc6_ = §§pop();
                                 if(_loc8_)
                                 {
                                    §§push(this._playfieldProxy);
                                    if(!_loc9_)
                                    {
                                       §§push(§§pop().playfieldDTO);
                                       if(_loc8_)
                                       {
                                          _loc7_ = §§pop().grounds;
                                          while(true)
                                          {
                                             §§push(§§hasnext(_loc7_,_loc6_));
                                             if(!(_loc9_ && Boolean(this)))
                                             {
                                                break loop0;
                                             }
                                             break;
                                          }
                                          loop2:
                                          while(§§pop())
                                          {
                                             _loc5_ = §§nextvalue(_loc6_,_loc7_);
                                             if(_loc8_)
                                             {
                                                this._boulderCache.push(_loc5_);
                                             }
                                             while(true)
                                             {
                                                continue loop2;
                                             }
                                          }
                                          addr286:
                                          if(_loc8_)
                                          {
                                             this._iterationSize = Math.max(1,(this._boulderCache.length * 5 + this._decoCache.length + this._groundCache.length + this._buildingCache.length) / 50);
                                             addr289:
                                             if(_loc8_)
                                             {
                                                this.generateItems();
                                                if(!_loc9_)
                                                {
                                                   sendNotification(ApplicationNotificationConstants.CREATE_CLIENT_FIELD_OBJECTS);
                                                   if(_loc9_)
                                                   {
                                                   }
                                                }
                                             }
                                             sendNotification(ApplicationNotificationConstants.INFRASTRUCTURE_FEATURE_STATUS_CHANGED);
                                          }
                                          return;
                                          addr285:
                                          addr284:
                                          addr177:
                                       }
                                       addr217:
                                       _loc7_ = §§pop().decorations;
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc7_,_loc6_));
                                          if(_loc8_ || Boolean(_loc2_))
                                          {
                                             if(§§pop())
                                             {
                                                _loc4_ = §§nextvalue(_loc6_,_loc7_);
                                                if(_loc8_ || Boolean(param1))
                                                {
                                                   this._decoCache.push(_loc4_);
                                                }
                                                continue;
                                             }
                                             if(_loc8_)
                                             {
                                             }
                                             §§goto(addr285);
                                          }
                                          §§goto(addr284);
                                       }
                                    }
                                    addr214:
                                    §§push(§§pop().playfieldDTO);
                                    if(_loc8_)
                                    {
                                       §§goto(addr217);
                                    }
                                    _loc7_ = §§pop().boulders;
                                    §§goto(addr283);
                                 }
                                 addr210:
                                 §§push(this._playfieldProxy);
                                 if(_loc9_)
                                 {
                                 }
                                 §§goto(addr214);
                                 §§push(§§pop().playfieldDTO);
                              }
                              _loc6_ = §§pop();
                              if(_loc8_ || Boolean(_loc3_))
                              {
                              }
                              §§goto(addr286);
                           }
                           addr204:
                           §§push(0);
                           if(!_loc9_)
                           {
                              _loc6_ = §§pop();
                              if(_loc8_)
                              {
                                 §§goto(addr210);
                              }
                              §§goto(addr286);
                           }
                           §§goto(addr256);
                        }
                        §§goto(addr210);
                        §§push(this._playfieldProxy);
                     }
                     if(_loc8_)
                     {
                        if(_loc8_)
                        {
                           §§goto(addr256);
                           §§push(0);
                        }
                        §§goto(addr289);
                     }
                     §§goto(addr286);
                  }
                  break;
               }
               while(true)
               {
                  if(!§§pop())
                  {
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        if(_loc8_ || Boolean(_loc2_))
                        {
                           if(!_loc9_)
                           {
                              §§goto(addr204);
                           }
                        }
                     }
                     §§goto(addr286);
                  }
                  else
                  {
                     _loc3_ = §§nextvalue(_loc6_,_loc7_);
                     if(!_loc9_)
                     {
                        this._groundCache.push(_loc3_);
                     }
                     §§goto(addr177);
                  }
               }
            }
            addr62:
            this._timerProxy = TimerProxy(facade.retrieveProxy(TimerProxy.NAME));
            if(_loc8_)
            {
               §§goto(addr72);
            }
            §§goto(addr84);
         }
         this._playfieldProxy = PlayfieldProxy(facade.retrieveProxy(PlayfieldProxy.NAME));
         if(!(_loc9_ && Boolean(_loc2_)))
         {
            §§goto(addr62);
         }
         §§goto(addr84);
      }
      
      private function generateItems() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:int = 0;
         while(true)
         {
            if(_loc1_ >= this._iterationSize)
            {
               if(_loc2_)
               {
                  break;
               }
               addr235:
               §§push(Boolean(this._buildingCache.length));
            }
            else
            {
               _loc1_++;
               if(!_loc3_)
               {
                  if(this._buildingCache.length)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_++;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           §§push(this._playfieldProxy);
                           if(_loc2_ || _loc3_)
                           {
                              §§pop().generateBuildings(this._buildingCache.pop());
                              if(_loc2_)
                              {
                              }
                           }
                           addr111:
                           §§pop().generateDecorations(this._decoCache.pop());
                           if(_loc2_)
                           {
                              addr117:
                              if(this._boulderCache.length)
                              {
                                 if(_loc2_ || _loc3_)
                                 {
                                    _loc1_++;
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                    addr212:
                                    §§push(Boolean(this._groundCache.length));
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       addr223:
                                       if(!§§pop())
                                       {
                                          if(_loc2_)
                                          {
                                             §§pop();
                                             if(_loc2_ || Boolean(_loc1_))
                                             {
                                             }
                                             addr254:
                                             TweenMax.delayedCall(1 / 24,this.generateItems);
                                             if(_loc2_)
                                             {
                                                addr263:
                                             }
                                             §§goto(addr266);
                                          }
                                       }
                                    }
                                 }
                                 break;
                              }
                              continue;
                           }
                        }
                        §§goto(addr235);
                     }
                     addr68:
                     §§push(this._playfieldProxy);
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§pop().generateGrounds(this._groundCache.pop());
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           addr88:
                           if(this._decoCache.length)
                           {
                              if(_loc2_ || Boolean(this))
                              {
                                 _loc1_++;
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(this._playfieldProxy);
                                    if(_loc3_)
                                    {
                                    }
                                    addr145:
                                    §§pop().generateBoulders(this._boulderCache.pop());
                                    if(!_loc2_)
                                    {
                                       break;
                                    }
                                    continue;
                                 }
                                 addr187:
                                 §§push(Boolean(this._boulderCache.length));
                                 if(!_loc3_)
                                 {
                                    addr193:
                                    §§push(§§pop());
                                    if(_loc2_ || Boolean(_loc1_))
                                    {
                                       addr201:
                                       if(!§§pop())
                                       {
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§pop();
                                             if(!_loc3_)
                                             {
                                                §§goto(addr212);
                                             }
                                             §§goto(addr263);
                                          }
                                       }
                                    }
                                    §§goto(addr223);
                                 }
                              }
                           }
                           §§goto(addr117);
                        }
                        addr266:
                        return;
                     }
                     §§goto(addr111);
                  }
                  if(this._groundCache.length)
                  {
                     if(!_loc2_)
                     {
                        continue;
                     }
                     _loc1_++;
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr68);
                     }
                     §§goto(addr263);
                  }
                  §§goto(addr88);
               }
               §§goto(addr145);
               §§push(this._playfieldProxy);
            }
            if(§§pop())
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr254);
               }
            }
            else
            {
               this.finishRedraw();
            }
            §§goto(addr254);
         }
         §§push(Boolean(this._decoCache.length));
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§push(§§pop());
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§pop();
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr187);
                     }
                     §§goto(addr235);
                  }
                  §§goto(addr223);
               }
            }
            §§goto(addr201);
         }
         §§goto(addr193);
      }
      
      private function finishRedraw() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._serverComProxy.stopServerSpool();
         }
         var _loc1_:QuestProxy = facade.retrieveProxy(QuestProxy.NAME) as QuestProxy;
         if(!_loc3_)
         {
            this._playfieldProxy.updateShops();
            if(_loc2_)
            {
               sendNotification(ApplicationNotificationConstants.FIELD_GENERATED);
               if(!(_loc3_ && _loc2_))
               {
                  this._timerProxy.stopRenderTimer = false;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr77);
            }
            sendNotification(ApplicationNotificationConstants.RESUME_ALL_WALKERS);
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.recheckClickTasks();
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr77);
               }
            }
            addr77:
            sendNotification(ApplicationNotificationConstants.HORIZON_REDRAW,this._playfieldProxy.config.gfxId);
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr116);
         }
         sendNotification(ApplicationNotificationConstants.FIELD_CENTER_ON_POINT,HorizionSettingsVo.centerPoint(this._playfieldProxy.config.gfxId));
         if(!(_loc3_ && Boolean(this)))
         {
            addr116:
            TweenMax.delayedCall(2,sendNotification,[ApplicationNotificationConstants.STOP_PLAYFIELD_LOADING_ANIMATION]);
            return;
         }
         §§goto(addr77);
      }
   }
}

