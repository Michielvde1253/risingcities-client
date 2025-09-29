package net.bigpoint.cityrama.view.settingsbar
{
   import com.greensock.TweenMax;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import mx.collections.ArrayCollection;
   import mx.collections.ArrayList;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.constants.quest.QuestSystemTypeConstants;
   import net.bigpoint.cityrama.model.CityProxy;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.professionals.ProfessionalProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemPermissionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldLightVo;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.model.urbies.SpawnProxy;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IFloaterObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.cityrama.view.settingsbar.ui.components.SettingsBarView;
   import net.bigpoint.field3d.interfaces.IObject3D;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class SettingsBarMediator extends Mediator
   {
      public static const NAME:String = "SettingsBarMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "SettingsBarMediator";
      }
      
      private var _playfieldObjects:PlayfieldObjectsProxy;
      
      private var _socketProxy:ServerCommunicationProxy;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _cityProxy:CityProxy;
      
      private var packIndex:int = 0;
      
      public function SettingsBarMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
         }
      }
      
      private function configureMessageSpool() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.settingsBar);
            if(!_loc1_)
            {
               §§pop().toggleSpool.selected = this._socketProxy.clientSpool;
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr47);
            }
            §§goto(addr41);
         }
         addr41:
         §§pop().toggleSpool.addEventListener(MouseEvent.CLICK,this.handleSpoolClick);
         addr47:
         this.settingsBar;
      }
      
      private function handleSpoolClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(this.settingsBar);
            if(!(_loc3_ && _loc2_))
            {
               if(§§pop().toggleSpool.selected)
               {
                  if(_loc2_)
                  {
                     §§push(this.settingsBar);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr85);
                  }
                  addr69:
                  §§goto(addr85);
               }
               else
               {
                  §§push(this.settingsBar);
               }
               §§pop().toggleSpool.label = "start spool";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr85);
            }
            §§pop().toggleSpool.label = "stop and send spool";
            if(_loc2_ || Boolean(this))
            {
               §§push(this._socketProxy);
               if(_loc2_)
               {
                  §§pop().startClientSpool();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr85);
               }
               §§goto(addr84);
            }
            §§goto(addr69);
         }
         addr84:
         §§pop().stopClientSpool();
         addr85:
         this._socketProxy;
      }
      
      private function initGoodList() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc3_:ConfigGoodDTO = null;
         var _loc4_:* = null;
         var _loc5_:EventProxy = null;
         var _loc1_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc2_:ArrayList = new ArrayList();
         for each(_loc3_ in _loc1_.config.goods)
         {
            if(_loc8_ || Boolean(_loc1_))
            {
               §§push(ResourceManager.getInstance().getString(String("rcl.goods.goodname"),String("rcl.goods.goodname." + _loc3_.localeId)));
               if(_loc8_)
               {
                  §§push(§§pop());
                  if(_loc9_ && Boolean(this))
                  {
                  }
                  addr86:
                  §§push("");
                  if(_loc8_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc9_ && Boolean(_loc2_))
                        {
                        }
                        addr162:
                        _loc2_.addItem({
                           "name":_loc4_,
                           "cGood":_loc3_
                        });
                        continue;
                     }
                     addr154:
                     §§push(_loc4_);
                     §§push("");
                  }
                  if(§§pop() == §§pop())
                  {
                     if(!_loc8_)
                     {
                        continue;
                     }
                     _loc4_ = "zZz Unkown maybe nonrunning Event";
                     if(_loc9_)
                     {
                        continue;
                     }
                  }
                  §§goto(addr162);
               }
               _loc4_ = §§pop();
               §§push(_loc4_);
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  §§goto(addr86);
               }
               §§goto(addr154);
            }
            _loc5_ = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
            if(_loc8_ || Boolean(this))
            {
               §§push(LocaUtils);
               §§push("rcl.citysquarequests.");
               if(!_loc9_)
               {
                  §§push(§§pop() + _loc5_.currentRunningEventQuestLocaleId);
               }
               §§push("rcl.citysquarequests.");
               if(!_loc9_)
               {
                  §§push(_loc5_.currentRunningEventQuestLocaleId);
                  if(!_loc9_)
                  {
                     §§push(§§pop() + §§pop());
                     if(!_loc9_)
                     {
                        §§push(§§pop() + ".goods.goodname.");
                        if(_loc8_)
                        {
                        }
                        addr143:
                        §§push(§§pop().getString(§§pop(),§§pop()));
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop());
                        }
                        _loc4_ = §§pop();
                     }
                  }
                  addr142:
                  §§goto(addr143);
                  §§push(§§pop() + §§pop());
               }
               §§goto(addr142);
               §§push(_loc3_.localeId);
            }
            §§goto(addr154);
         }
         if(!_loc9_)
         {
            _loc2_.source.sortOn(["name"]);
            if(!_loc9_)
            {
               §§push(this.settingsBar);
               if(_loc8_)
               {
                  §§pop().goodsList.dataProvider = _loc2_;
                  if(_loc9_)
                  {
                  }
                  §§goto(addr216);
               }
               §§goto(addr211);
            }
         }
         if(_loc2_.length > 0)
         {
            if(_loc8_ || Boolean(_loc2_))
            {
               addr211:
               §§pop().goodsList.selectedItem = _loc2_.getItemAt(0);
               addr216:
               return;
               §§push(this.settingsBar);
            }
         }
         §§goto(addr216);
      }
      
      private function initPlayfieldList() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc3_:ConfigPlayfieldDTO = null;
         var _loc4_:* = null;
         var _loc1_:ArrayCollection = new ArrayCollection();
         var _loc2_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         for each(_loc3_ in _loc2_.config.playfields)
         {
            if(!(_loc8_ || Boolean(_loc1_)))
            {
               continue;
            }
            var _loc7_:* = _loc3_.id;
            if(!(_loc9_ && Boolean(this)))
            {
               §§push(1);
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  §§push(_loc7_);
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc8_)
                        {
                        }
                        addr212:
                        §§push(3);
                        if(!(_loc8_ || Boolean(_loc3_)))
                        {
                           addr229:
                           if(§§pop() === _loc7_)
                           {
                              addr231:
                              §§push(4);
                              if(_loc9_)
                              {
                              }
                           }
                           else
                           {
                              §§push(0);
                           }
                        }
                        addr243:
                        switch(§§pop())
                        {
                           case 1:
                              §§push("Standard");
                              if(!(_loc9_ && Boolean(_loc1_)))
                              {
                                 addr75:
                                 _loc4_ = §§pop();
                                 if(_loc8_ || Boolean(this))
                                 {
                                    break;
                                 }
                                 addr96:
                                 break;
                              }
                              addr117:
                              _loc4_ = §§pop();
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 addr132:
                              }
                              break;
                           case 2:
                              §§push("Coastal");
                              if(!_loc9_)
                              {
                                 _loc4_ = §§pop();
                                 if(!(_loc8_ || Boolean(_loc1_)))
                                 {
                                    continue;
                                 }
                                 §§goto(addr96);
                              }
                              else
                              {
                                 addr106:
                                 _loc4_ = §§pop();
                                 if(_loc8_ || Boolean(this))
                                 {
                                    break;
                                 }
                                 §§goto(addr132);
                              }
                           case 3:
                              §§push("Suburban");
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 §§goto(addr106);
                              }
                              else
                              {
                                 §§goto(addr117);
                              }
                           case 4:
                              §§goto(addr117);
                              §§push("Mountain");
                           default:
                              §§push("unknown playfield");
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 _loc4_ = §§pop();
                                 if(!_loc9_)
                                 {
                                    break;
                                 }
                                 §§goto(addr132);
                              }
                              else
                              {
                                 §§goto(addr75);
                              }
                        }
                        _loc1_.addItem(_loc4_);
                        continue;
                     }
                     §§push(2);
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        §§push(_loc7_);
                        if(_loc8_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc9_ && Boolean(this)))
                              {
                                 §§push(2);
                                 if(_loc9_ && Boolean(_loc1_))
                                 {
                                 }
                              }
                              else
                              {
                                 §§goto(addr212);
                              }
                              §§goto(addr243);
                           }
                           else
                           {
                              §§push(3);
                              if(_loc8_)
                              {
                              }
                           }
                        }
                        §§goto(addr229);
                     }
                     §§goto(addr212);
                  }
                  addr209:
                  if(§§pop() === §§pop())
                  {
                     if(_loc8_)
                     {
                        §§goto(addr212);
                     }
                     §§goto(addr231);
                  }
                  else
                  {
                     §§push(4);
                     if(_loc8_ || Boolean(_loc1_))
                     {
                        §§goto(addr229);
                     }
                  }
                  §§goto(addr212);
               }
               addr206:
               §§push(_loc7_);
               if(_loc8_)
               {
                  §§goto(addr209);
               }
               §§goto(addr229);
            }
            §§push(1);
            if(!(_loc8_ || Boolean(_loc3_)))
            {
               §§goto(addr206);
            }
            §§goto(addr212);
         }
         if(_loc8_ || Boolean(_loc2_))
         {
            this.settingsBar.playfieldBar.dataProvider = _loc1_;
         }
      }
      
      private function configureCheatListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.settingsBar);
            if(!_loc2_)
            {
               §§pop().vcCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
               if(!_loc2_)
               {
                  §§push(this.settingsBar);
                  if(!_loc2_)
                  {
                     §§pop().rcCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr148);
                  }
                  addr135:
                  §§pop().moodCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                  if(_loc1_ || Boolean(this))
                  {
                     §§goto(addr148);
                  }
                  §§goto(addr160);
               }
               §§push(this.settingsBar);
               if(!_loc2_)
               {
                  §§pop().ppCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                  if(_loc1_)
                  {
                     §§push(this.settingsBar);
                     if(_loc1_)
                     {
                        §§pop().epCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                        if(!_loc2_)
                        {
                           §§push(this.settingsBar);
                           if(_loc1_ || _loc1_)
                           {
                           }
                        }
                        addr85:
                        §§push(this.settingsBar);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§pop().lvlCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                           if(_loc1_ || _loc1_)
                           {
                              §§push(this.settingsBar);
                              if(_loc1_ || _loc2_)
                              {
                                 §§pop().pwrCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                                 if(!_loc2_)
                                 {
                                    §§push(this.settingsBar);
                                    if(_loc1_)
                                    {
                                       §§goto(addr135);
                                    }
                                    §§goto(addr242);
                                 }
                                 addr148:
                                 §§push(this.settingsBar);
                                 if(!_loc2_)
                                 {
                                    addr152:
                                    §§pop().worCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                                    if(!_loc2_)
                                    {
                                       addr160:
                                       §§push(this.settingsBar);
                                       if(_loc2_)
                                       {
                                       }
                                       addr232:
                                       §§pop().grantgoodsnButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                                       if(_loc2_)
                                       {
                                       }
                                       §§goto(addr248);
                                    }
                                    addr242:
                                    this.settingsBar.playfieldBar.addEventListener(IndexChangeEvent.CHANGING,this.playfieldChangeRequestHandler);
                                    §§goto(addr248);
                                 }
                                 §§pop().ricCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                                 if(_loc1_ || Boolean(this))
                                 {
                                 }
                                 addr248:
                                 return;
                              }
                           }
                           §§goto(addr242);
                        }
                     }
                     addr186:
                     §§pop().academicsCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                     if(_loc1_ || _loc1_)
                     {
                        addr199:
                        §§push(this.settingsBar);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§pop().grantPermissionButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this.settingsBar);
                              if(_loc1_)
                              {
                              }
                           }
                           §§goto(addr242);
                        }
                        §§goto(addr232);
                     }
                  }
                  §§goto(addr160);
               }
               §§goto(addr152);
            }
            §§pop().xpCheatButton.addEventListener(MouseEvent.CLICK,this.cheatClicked);
            if(_loc1_)
            {
               §§goto(addr85);
            }
            §§goto(addr199);
         }
         §§push(this.settingsBar);
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr186);
         }
         §§goto(addr152);
      }
      
      private function cheatClicked(param1:MouseEvent) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         if(!(_loc8_ && Boolean(this)))
         {
            facade.sendNotification(ApplicationNotificationConstants.EVENTS_CHANGED);
         }
         var _loc6_:* = param1.target.id;
         if(_loc7_)
         {
            §§push("vcCheatButton");
            if(_loc7_ || Boolean(param1))
            {
               if(§§pop() === _loc6_)
               {
                  if(_loc7_)
                  {
                     §§push(0);
                     if(_loc8_ && Boolean(_loc3_))
                     {
                        addr823:
                     }
                  }
                  else
                  {
                     addr799:
                     §§push(4);
                     if(!_loc8_)
                     {
                        addr802:
                     }
                  }
               }
               else
               {
                  §§push("rcCheatButton");
                  if(!(_loc8_ && Boolean(this)))
                  {
                     if(§§pop() === _loc6_)
                     {
                        if(_loc7_)
                        {
                           §§push(1);
                           if(!(_loc7_ || Boolean(_loc3_)))
                           {
                              §§goto(addr802);
                           }
                        }
                        else
                        {
                           addr868:
                           §§push(8);
                           if(_loc8_)
                           {
                              addr924:
                           }
                        }
                     }
                     else
                     {
                        §§push("ppCheatButton");
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           if(§§pop() === _loc6_)
                           {
                              if(_loc7_)
                              {
                                 §§push(2);
                                 if(_loc8_)
                                 {
                                    addr834:
                                 }
                              }
                              else
                              {
                                 addr847:
                                 §§push(7);
                                 if(!(_loc7_ || Boolean(_loc3_)))
                                 {
                                    addr908:
                                 }
                              }
                           }
                           else
                           {
                              §§push("epCheatButton");
                              if(!_loc8_)
                              {
                                 if(§§pop() === _loc6_)
                                 {
                                    if(!_loc8_)
                                    {
                                       §§push(3);
                                       if(!_loc7_)
                                       {
                                          addr938:
                                       }
                                    }
                                    else
                                    {
                                       addr905:
                                       §§push(10);
                                       if(_loc7_)
                                       {
                                          §§goto(addr908);
                                       }
                                       else
                                       {
                                          §§goto(addr924);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push("xpCheatButton");
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                              if(§§pop() === _loc6_)
                              {
                                 if(!_loc8_)
                                 {
                                    §§goto(addr799);
                                 }
                                 else
                                 {
                                    addr889:
                                    §§push(9);
                                    if(!_loc7_)
                                    {
                                       §§goto(addr938);
                                    }
                                 }
                              }
                              else
                              {
                                 §§push("lvlCheatButton");
                                 if(!(_loc8_ && Boolean(_loc3_)))
                                 {
                                    if(§§pop() === _loc6_)
                                    {
                                       if(!_loc8_)
                                       {
                                          §§push(5);
                                          if(_loc7_ || Boolean(param1))
                                          {
                                             §§goto(addr823);
                                          }
                                          else
                                          {
                                             §§goto(addr938);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr905);
                                       }
                                    }
                                    else
                                    {
                                       §§push("pwrCheatButton");
                                       if(!_loc8_)
                                       {
                                          if(§§pop() === _loc6_)
                                          {
                                             if(!_loc8_)
                                             {
                                                §§push(6);
                                                if(_loc7_)
                                                {
                                                   §§goto(addr834);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr868);
                                             }
                                             §§goto(addr924);
                                          }
                                          else
                                          {
                                             §§push("moodCheatButton");
                                             if(_loc8_ && Boolean(this))
                                             {
                                             }
                                             addr864:
                                             if(§§pop() === _loc6_)
                                             {
                                                if(_loc7_)
                                                {
                                                   §§goto(addr868);
                                                }
                                                else
                                                {
                                                   §§goto(addr889);
                                                }
                                             }
                                             else
                                             {
                                                §§push("ricCheatButton");
                                                if(_loc7_ || Boolean(this))
                                                {
                                                }
                                                addr933:
                                                if(§§pop() === _loc6_)
                                                {
                                                   addr935:
                                                   §§push(12);
                                                   if(_loc7_)
                                                   {
                                                      §§goto(addr938);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(13);
                                                }
                                             }
                                          }
                                       }
                                       if(§§pop() === _loc6_)
                                       {
                                          if(!_loc8_)
                                          {
                                             §§goto(addr847);
                                          }
                                          else
                                          {
                                             §§goto(addr868);
                                          }
                                       }
                                       else
                                       {
                                          §§push("worCheatButton");
                                          if(!(_loc8_ && Boolean(_loc3_)))
                                          {
                                             §§goto(addr864);
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                        }
                        if(§§pop() === _loc6_)
                        {
                           if(!(_loc8_ && Boolean(_loc3_)))
                           {
                              §§goto(addr889);
                           }
                        }
                        else
                        {
                           §§push("academicsCheatButton");
                           if(_loc8_)
                           {
                           }
                        }
                        §§goto(addr935);
                     }
                  }
                  if(§§pop() === _loc6_)
                  {
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        §§goto(addr905);
                     }
                     §§goto(addr924);
                  }
                  else
                  {
                     §§push("grantPermissionButton");
                     if(_loc8_)
                     {
                     }
                     §§goto(addr933);
                  }
               }
               addr943:
               loop0:
               while(true)
               {
                  switch(§§pop())
                  {
                     case 0:
                        §§push(this.settingsBar);
                        if(!_loc8_)
                        {
                           §§push(§§pop().vcCheatInput.text);
                           if(!_loc8_)
                           {
                              _loc3_ = §§pop();
                              addr597:
                              if(!(_loc8_ && Boolean(_loc2_)))
                              {
                                 §§push("vc");
                                 if(!(_loc8_ && Boolean(_loc3_)))
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc7_)
                                    {
                                       break;
                                    }
                                    addr343:
                                    §§push("ric");
                                    if(!_loc8_)
                                    {
                                       addr346:
                                       _loc2_ = §§pop();
                                       if(!(_loc8_ && Boolean(this)))
                                       {
                                          break;
                                       }
                                       addr955:
                                       addr675:
                                       §§push("good");
                                       if(_loc7_ || Boolean(this))
                                       {
                                       }
                                       §§goto(addr701);
                                    }
                                    addr683:
                                    _loc2_ = §§pop();
                                    if(_loc8_ && Boolean(this))
                                    {
                                    }
                                    §§goto(addr709);
                                 }
                                 else
                                 {
                                    addr126:
                                    _loc2_ = §§pop();
                                    if(_loc7_)
                                    {
                                       break;
                                    }
                                    addr442:
                                    §§push(this.settingsBar);
                                    if(_loc7_ || Boolean(param1))
                                    {
                                       addr451:
                                       §§push(§§pop().permissionsList.selectedItem == null);
                                       if(!(_loc8_ && Boolean(this)))
                                       {
                                          addr462:
                                          if(§§pop())
                                          {
                                             if(!_loc8_)
                                             {
                                                §§goto(addr465);
                                             }
                                          }
                                          addr480:
                                          §§push(int(parseInt(this.settingsBar.permissionsCountInput.text)));
                                          if(!_loc7_)
                                          {
                                             continue;
                                          }
                                          _loc5_ = §§pop();
                                          if(!_loc8_)
                                          {
                                             addr492:
                                             §§push("PER");
                                             if(!(_loc8_ && Boolean(_loc3_)))
                                             {
                                                addr500:
                                                _loc2_ = §§pop();
                                                if(_loc7_ || Boolean(this))
                                                {
                                                   addr577:
                                                   §§push(this.settingsBar);
                                                   if(_loc7_ || Boolean(param1))
                                                   {
                                                      addr699:
                                                      §§push((§§pop().permissionsList.selectedItem.perm as ConfigPlayfieldItemPermissionDTO).id);
                                                      if(!(_loc8_ && Boolean(_loc3_)))
                                                      {
                                                         §§push("");
                                                         if(_loc7_)
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc7_ || Boolean(this))
                                                            {
                                                               addr541:
                                                               _loc3_ = §§pop();
                                                               if(!_loc8_)
                                                               {
                                                                  break loop0;
                                                               }
                                                            }
                                                            §§goto(addr701);
                                                         }
                                                         addr700:
                                                         addr701:
                                                         _loc3_ = §§pop();
                                                         if(!(_loc8_ && Boolean(this)))
                                                         {
                                                            addr709:
                                                            break;
                                                         }
                                                         return;
                                                         §§push(§§pop() + §§pop());
                                                      }
                                                      §§goto(addr700);
                                                      §§push("");
                                                   }
                                                   §§push(§§pop().goodsCountInput.text == null);
                                                   if(_loc7_)
                                                   {
                                                      addr583:
                                                      §§push(§§pop());
                                                      if(_loc7_)
                                                      {
                                                         addr586:
                                                         if(!§§pop())
                                                         {
                                                            if(!_loc8_)
                                                            {
                                                               §§pop();
                                                               if(_loc7_ || Boolean(_loc2_))
                                                               {
                                                               }
                                                            }
                                                         }
                                                         addr612:
                                                         §§push(§§pop());
                                                      }
                                                      if(!§§pop())
                                                      {
                                                         if(_loc8_ && Boolean(param1))
                                                         {
                                                         }
                                                      }
                                                   }
                                                   addr637:
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc8_ && Boolean(this)))
                                                      {
                                                         §§goto(addr645);
                                                      }
                                                      break;
                                                   }
                                                }
                                                §§push(int(parseInt(this.settingsBar.goodsCountInput.text)));
                                                if(!(_loc7_ || Boolean(_loc3_)))
                                                {
                                                   continue;
                                                }
                                                _loc4_ = §§pop();
                                                if(_loc8_ && Boolean(_loc3_))
                                                {
                                                }
                                                §§goto(addr675);
                                             }
                                             §§goto(addr683);
                                          }
                                       }
                                       §§pop();
                                       if(_loc7_ || Boolean(this))
                                       {
                                          §§push(this.settingsBar);
                                          if(_loc7_)
                                          {
                                             addr633:
                                             §§goto(addr637);
                                             §§push(§§pop().goodsList.selectedItem == null);
                                          }
                                       }
                                    }
                                 }
                                 addr693:
                                 §§goto(addr699);
                                 §§push((§§pop().goodsList.selectedItem.cGood as ConfigGoodDTO).id);
                              }
                              §§push(this.settingsBar);
                              if(_loc7_ || Boolean(this))
                              {
                                 addr606:
                                 §§push(§§pop().goodsCountInput.text == "");
                                 if(!_loc8_)
                                 {
                                    §§goto(addr612);
                                 }
                                 §§goto(addr637);
                              }
                              §§goto(addr693);
                           }
                           else
                           {
                              addr368:
                              _loc3_ = §§pop();
                              if(_loc7_ || Boolean(this))
                              {
                                 §§push("tea");
                                 if(_loc7_)
                                 {
                                 }
                                 §§goto(addr500);
                              }
                           }
                           addr691:
                           §§goto(addr693);
                           §§push(this.settingsBar);
                        }
                        else
                        {
                           addr75:
                           §§push(§§pop().rcCheatInput.text);
                           if(_loc7_ || Boolean(this))
                           {
                              _loc3_ = §§pop();
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 §§push("rc");
                                 if(!_loc8_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                       break;
                                    }
                                 }
                                 else
                                 {
                                    addr216:
                                    _loc2_ = §§pop();
                                    if(!(_loc8_ && Boolean(_loc2_)))
                                    {
                                       break;
                                    }
                                 }
                                 §§goto(addr597);
                              }
                              else
                              {
                                 §§goto(addr343);
                              }
                           }
                           else
                           {
                              addr120:
                              _loc3_ = §§pop();
                              if(_loc8_)
                              {
                                 addr259:
                                 break;
                              }
                              §§push("pp");
                              if(!_loc8_)
                              {
                                 §§goto(addr126);
                              }
                              §§goto(addr480);
                           }
                           §§goto(addr691);
                        }
                        addr379:
                        _loc2_ = §§pop();
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           addr387:
                           break;
                        }
                        §§goto(addr480);
                        break;
                     case 1:
                        §§push(this.settingsBar);
                        if(!(_loc8_ && Boolean(_loc2_)))
                        {
                           §§goto(addr75);
                        }
                        else
                        {
                           addr170:
                           §§push(§§pop().xpCheatInput.text);
                           if(!_loc8_)
                           {
                              _loc3_ = §§pop();
                              if(_loc7_ || Boolean(param1))
                              {
                                 §§push("xp");
                                 if(_loc7_)
                                 {
                                    _loc2_ = §§pop();
                                    if(!_loc8_)
                                    {
                                       break;
                                    }
                                    §§goto(addr259);
                                 }
                              }
                              else
                              {
                                 §§goto(addr597);
                              }
                              §§goto(addr675);
                           }
                           else
                           {
                              addr245:
                              _loc3_ = §§pop();
                              if(!_loc8_)
                              {
                                 §§push("pwr");
                                 if(!(_loc8_ && Boolean(this)))
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc8_)
                                    {
                                       addr465:
                                       return;
                                    }
                                    §§goto(addr259);
                                 }
                                 else
                                 {
                                    §§goto(addr541);
                                 }
                              }
                           }
                        }
                        §§goto(addr645);
                     case 2:
                        §§push(this.settingsBar);
                        if(!_loc8_)
                        {
                           §§push(§§pop().ppCheatInput.text);
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              §§goto(addr120);
                           }
                           else
                           {
                              addr305:
                              _loc3_ = §§pop();
                              if(_loc7_ || Boolean(this))
                              {
                                 §§push("wor");
                                 if(!_loc8_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                       break;
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr541);
                                 }
                                 §§goto(addr500);
                              }
                           }
                           §§goto(addr645);
                        }
                        else
                        {
                           addr235:
                           §§push(§§pop().pwrCheatInput.text);
                           if(!(_loc8_ && Boolean(_loc2_)))
                           {
                              §§goto(addr245);
                           }
                           else
                           {
                              addr275:
                              _loc3_ = §§pop();
                              if(!(_loc8_ && Boolean(param1)))
                              {
                                 §§push("moo");
                                 if(_loc7_ || Boolean(_loc2_))
                                 {
                                    addr291:
                                    _loc2_ = §§pop();
                                    if(!_loc8_)
                                    {
                                       break;
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr379);
                                 }
                              }
                           }
                           §§goto(addr691);
                        }
                     case 3:
                        §§push(this.settingsBar);
                        if(_loc7_)
                        {
                           §§push(§§pop().epCheatInput.text);
                           if(!_loc8_)
                           {
                              _loc3_ = §§pop();
                              if(_loc7_ || Boolean(this))
                              {
                                 §§push("ep");
                                 if(!_loc8_)
                                 {
                                    _loc2_ = §§pop();
                                    if(!(_loc8_ && Boolean(this)))
                                    {
                                       break;
                                    }
                                    §§goto(addr480);
                                 }
                                 else
                                 {
                                    §§goto(addr291);
                                 }
                              }
                              §§goto(addr500);
                           }
                        }
                        else
                        {
                           addr330:
                           §§push(§§pop().ricCheatInput.text);
                           if(!_loc8_)
                           {
                              addr335:
                              _loc3_ = §§pop();
                              if(!(_loc8_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr343);
                              }
                              else
                              {
                                 addr418:
                                 §§push(this.settingsBar);
                                 if(_loc7_)
                                 {
                                    §§push(§§pop().permissionsCountInput.text == "");
                                    if(!(_loc8_ && Boolean(this)))
                                    {
                                       addr433:
                                       §§push(§§pop());
                                       if(_loc7_)
                                       {
                                          if(!§§pop())
                                          {
                                             if(_loc7_)
                                             {
                                                §§pop();
                                                if(_loc7_)
                                                {
                                                   §§goto(addr442);
                                                }
                                                §§goto(addr559);
                                             }
                                             §§goto(addr612);
                                          }
                                          §§goto(addr462);
                                       }
                                       §§goto(addr586);
                                    }
                                    §§goto(addr583);
                                 }
                                 §§goto(addr699);
                              }
                           }
                        }
                        §§goto(addr691);
                     case 4:
                        §§push(this.settingsBar);
                        if(!(_loc8_ && Boolean(this)))
                        {
                           §§goto(addr170);
                        }
                        else
                        {
                           §§goto(addr200);
                        }
                     case 5:
                        §§push(this.settingsBar);
                        if(!(_loc8_ && Boolean(this)))
                        {
                           addr200:
                           §§push(§§pop().lvlCheatInput.text);
                           if(!_loc8_)
                           {
                              _loc3_ = §§pop();
                              if(!_loc8_)
                              {
                                 §§push("lvl");
                                 if(_loc7_ || Boolean(this))
                                 {
                                    §§goto(addr216);
                                 }
                                 else
                                 {
                                    §§goto(addr346);
                                 }
                              }
                              else
                              {
                                 §§goto(addr492);
                              }
                              §§goto(addr343);
                           }
                           addr645:
                           return;
                        }
                        §§goto(addr451);
                        §§goto(addr451);
                     case 6:
                        §§push(this.settingsBar);
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           §§goto(addr235);
                        }
                        §§goto(addr633);
                     case 7:
                        §§push(this.settingsBar);
                        if(!_loc8_)
                        {
                           §§push(§§pop().moodCheatInput.text);
                           if(_loc7_ || Boolean(param1))
                           {
                              §§goto(addr275);
                           }
                           else
                           {
                              §§goto(addr335);
                           }
                        }
                        §§goto(addr693);
                     case 8:
                        §§push(this.settingsBar);
                        if(_loc7_)
                        {
                           §§push(§§pop().worCheatInput.text);
                           if(_loc7_)
                           {
                              §§goto(addr305);
                           }
                           else
                           {
                              §§goto(addr335);
                           }
                        }
                        else
                        {
                           addr365:
                           §§goto(addr368);
                           §§push(§§pop().academicsCheatInput.text);
                        }
                        §§goto(addr691);
                     case 9:
                        §§push(this.settingsBar);
                        if(!_loc8_)
                        {
                           §§goto(addr330);
                        }
                        §§goto(addr699);
                     case 10:
                        §§push(this.settingsBar);
                        if(_loc7_ || Boolean(this))
                        {
                           §§goto(addr365);
                        }
                        else
                        {
                           §§goto(addr451);
                        }
                     case 11:
                        §§push(this.settingsBar);
                        if(_loc7_)
                        {
                           §§push(§§pop().permissionsCountInput.text == null);
                           if(_loc7_ || Boolean(_loc2_))
                           {
                              §§push(§§pop());
                              if(_loc7_ || Boolean(_loc3_))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc7_)
                                    {
                                    }
                                    §§goto(addr586);
                                 }
                                 §§goto(addr433);
                              }
                              §§goto(addr583);
                           }
                           §§pop();
                           if(_loc7_)
                           {
                              §§goto(addr418);
                           }
                           §§goto(addr492);
                        }
                        §§goto(addr606);
                     case 12:
                        §§push(this.settingsBar);
                        if(!(_loc8_ && Boolean(_loc2_)))
                        {
                           §§goto(addr577);
                        }
                        §§goto(addr606);
                  }
                  facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,[_loc2_,_loc3_,_loc4_]);
                  §§goto(addr675);
               }
               facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,[_loc2_,_loc3_,_loc5_]);
               if(!(_loc8_ && Boolean(param1)))
               {
                  addr559:
                  return;
               }
               §§goto(addr955);
            }
            if(§§pop() === _loc6_)
            {
               if(_loc8_)
               {
               }
               §§goto(addr943);
            }
            else
            {
               §§goto(addr933);
               §§push("grantgoodsnButton");
            }
            §§goto(addr935);
         }
         §§push(11);
         if(!(_loc8_ && Boolean(this)))
         {
            §§goto(addr924);
         }
         else
         {
            §§goto(addr938);
         }
      }
      
      private function configureListener() : void
      {
      }
      
      private function handleShowWorldMap(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_WORLD_MAP,false);
         }
      }
      
      private function fakeFeatureUpdateClickedHandler(param1:MouseEvent) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc7_:String = null;
         var _loc2_:String = this.settingsBar.featureTextInput.text;
         var _loc3_:PlayerProxy = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         var _loc4_:MessageVo = new MessageVo();
         var _loc5_:Object = new Object();
         _loc5_.up = new Object();
         var _loc6_:Array = [];
         for each(_loc7_ in _loc3_.player.enabledFeatures)
         {
            if(!(_loc11_ && Boolean(param1)))
            {
               _loc6_.push(_loc7_);
            }
         }
         if(_loc10_)
         {
            _loc6_.push(_loc2_);
            if(_loc10_ || Boolean(_loc2_))
            {
               _loc5_.ef = _loc6_;
               if(_loc11_ && Boolean(_loc2_))
               {
               }
               §§goto(addr119);
            }
            §§goto(addr114);
         }
         _loc4_.json = _loc5_;
         if(!_loc11_)
         {
            addr114:
            sendNotification(ServerNotificationConstants.SERVER_MESSAGE_PLAYER_FEATURE_UPDATE,_loc4_);
            §§goto(addr119);
         }
         addr119:
      }
      
      private function fakeUpsellUpdateClickedHandler(param1:MouseEvent) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:TimerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         if(!(_loc7_ && Boolean(this)))
         {
            var _loc5_:* = this;
            §§push(_loc5_.packIndex);
            if(_loc8_)
            {
               §§push(§§pop() + 1);
            }
            var _loc6_:* = §§pop();
            if(_loc8_ || Boolean(_loc2_))
            {
               _loc5_.packIndex = _loc6_;
            }
            if(_loc8_)
            {
               this.packIndex %= 6;
            }
         }
         var _loc3_:MessageVo = new MessageVo();
         var _loc4_:Object = new Object();
         _loc4_.up = new Object();
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            _loc4_.up.id = 164 + this.packIndex;
            if(_loc8_ || Boolean(this))
            {
               _loc4_.up.c = ServerTagConstants.PAYMENT_UPSELL;
               if(!_loc7_)
               {
                  _loc4_.up.st = _loc2_.currentTimeStamp - 1000;
                  if(_loc8_)
                  {
                     _loc4_.up.d = 1000 * 60 * 60 * 24 * 3;
                     if(_loc8_ || Boolean(param1))
                     {
                     }
                     addr144:
                     sendNotification(ServerNotificationConstants.SERVER_MESSAGE_PLAYER_PAYMENT_UPSELL_UPDATE,_loc3_);
                  }
                  §§goto(addr149);
               }
            }
         }
         _loc3_.json = _loc4_;
         if(!_loc7_)
         {
            §§goto(addr144);
         }
         addr149:
      }
      
      private function handleSwitchPlayfield(param1:MouseEvent) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:PlayfieldLightVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._cityProxy.city.playfields;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc5_ && Boolean(param1))
               {
                  break;
               }
               if(_loc2_.configId != this._playfieldProxy.config.id)
               {
                  if(_loc5_ && Boolean(param1))
                  {
                     break;
                  }
                  sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["switchPlayfield",_loc2_.id]);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     break;
                  }
               }
            }
            return;
         }
      }
      
      private function fillWithStreets(param1:MouseEvent) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:* = 0;
         var _loc4_:Cuboid = null;
         var _loc2_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc2_);
            loop1:
            while(true)
            {
               §§push(this._playfieldProxy);
               while(§§pop() < §§pop().aquiredPlayFieldSize.width)
               {
                  §§push(0);
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     _loc3_ = §§pop();
                     if(_loc5_ || Boolean(param1))
                     {
                        addr89:
                        do
                        {
                           §§push(_loc3_);
                        }
                        while(!_loc6_);
                        
                        continue loop1;
                        addr89:
                     }
                     addr108:
                     _loc2_++;
                     if(!(_loc5_ || Boolean(param1)))
                     {
                        break;
                     }
                     continue loop0;
                  }
                  while(true)
                  {
                     §§push(this._playfieldProxy);
                     if(!_loc5_)
                     {
                        break;
                     }
                     if(§§pop() >= §§pop().aquiredPlayFieldSize.height)
                     {
                        if(!_loc5_)
                        {
                           continue loop0;
                        }
                        §§goto(addr108);
                     }
                     else
                     {
                        _loc4_ = new Cuboid(_loc2_,_loc3_,1,1,1);
                        if(_loc5_)
                        {
                           if(this._playfieldObjects.isFree(_loc4_))
                           {
                              if(_loc5_ || Boolean(param1))
                              {
                              }
                              §§goto(addr89);
                           }
                           addr88:
                           _loc3_++;
                           §§goto(addr89);
                        }
                        sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_CREATE_GROUND,{
                           "id":49,
                           "x":_loc2_,
                           "y":_loc3_
                        });
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           §§goto(addr88);
                        }
                        §§goto(addr89);
                     }
                  }
               }
               return;
            }
         }
      }
      
      private function handlePermissionCategoryChange(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.setPermissionCategory(param1.newIndex);
         }
      }
      
      private function initializePermissionCategories() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.settingsBar);
            if(!_loc2_)
            {
               §§pop().categoryList.dataProvider = new ArrayList(["ALL",ServerTagConstants.RESIDENTIAL,ServerTagConstants.SHOP,ServerTagConstants.POWERPLANT,ServerTagConstants.PRODUCTION,ServerTagConstants.DECORATION,ServerTagConstants.STREET,ServerTagConstants.SPECIAL]);
               if(_loc1_)
               {
                  §§push(this.settingsBar);
                  if(_loc2_ && _loc1_)
                  {
                  }
                  addr76:
                  §§pop().permissionsCountInput.text = "1";
               }
               §§goto(addr79);
            }
            §§pop().categoryList.selectedIndex = 1;
            if(_loc2_ && _loc1_)
            {
            }
            addr79:
            return;
         }
         §§goto(addr76);
         §§push(this.settingsBar);
      }
      
      private function setPermissionCategory(param1:int) : void
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc5_:ConfigTagDTO = null;
         var _loc6_:ArrayList = null;
         var _loc7_:ConfigPlayfieldItemPermissionDTO = null;
         var _loc8_:Vector.<ConfigPlayfieldItemDTO> = null;
         var _loc9_:ConfigPlayfieldItemDTO = null;
         var _loc2_:String = this.settingsBar.categoryList.dataProvider.getItemAt(param1) as String;
         var _loc3_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc4_:int = -1;
         for each(_loc5_ in _loc3_.config.tags)
         {
            if(_loc5_.tagName == _loc2_)
            {
               if(!(_loc12_ && Boolean(_loc3_)))
               {
                  _loc4_ = _loc5_.tagId;
               }
               break;
            }
         }
         _loc6_ = new ArrayList();
         if(_loc13_ || Boolean(_loc2_))
         {
            var _loc10_:int = 0;
            if(_loc13_ || Boolean(_loc2_))
            {
               for each(_loc7_ in _loc3_.config.permissions)
               {
                  _loc8_ = _loc3_.getConfigPlayfieldItemsByPermissionId(_loc7_.id);
                  if(_loc8_.length > 0)
                  {
                     if(_loc13_ || Boolean(param1))
                     {
                        _loc9_ = _loc8_[0];
                        if(!_loc12_)
                        {
                           §§push(_loc4_ == -1);
                           if(!(_loc12_ && Boolean(_loc2_)))
                           {
                              §§push(!§§pop());
                              if(_loc12_ && Boolean(this))
                              {
                              }
                              addr187:
                              if(§§pop())
                              {
                                 if(!_loc12_)
                                 {
                                    continue;
                                 }
                              }
                              else
                              {
                                 _loc6_.addItem({
                                    "name":ResourceManager.getInstance().getString(String("rcl.playfielditems.name"),String("rcl.playfielditems.name." + _loc9_.localeId)),
                                    "perm":_loc7_
                                 });
                              }
                              addr209:
                              continue;
                           }
                           if(§§pop())
                           {
                              if(!(_loc12_ && Boolean(this)))
                              {
                                 §§pop();
                                 if(_loc13_ || Boolean(_loc2_))
                                 {
                                 }
                                 §§goto(addr209);
                              }
                           }
                        }
                        §§goto(addr187);
                        §§push(_loc9_.tagIds.indexOf(_loc4_) == -1);
                     }
                  }
                  else
                  {
                     if(_loc4_ != -1)
                     {
                        continue;
                     }
                     if(_loc12_ && Boolean(_loc3_))
                     {
                        continue;
                     }
                  }
                  _loc6_.addItem({
                     "name":_loc7_.id + "_NO_CONFIG_PLAYFIELDITEMDTO",
                     "perm":_loc7_
                  });
               }
            }
            if(!_loc12_)
            {
               _loc6_.source.sortOn(["name"]);
               if(!_loc12_)
               {
                  §§push(this.settingsBar);
                  if(_loc13_)
                  {
                     §§pop().permissionsList.dataProvider = _loc6_;
                     if(_loc13_ || Boolean(param1))
                     {
                     }
                     §§goto(addr282);
                  }
                  §§goto(addr277);
               }
               addr275:
               addr277:
               §§pop().permissionsList.selectedItem = _loc6_.getItemAt(0);
               addr282:
               return;
               §§push(this.settingsBar);
            }
         }
         if(_loc6_.length > 0)
         {
            if(!(_loc12_ && Boolean(_loc2_)))
            {
               §§goto(addr275);
            }
         }
         §§goto(addr282);
      }
      
      private function handleShowUpsellMediumLayer(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(MiniLayerConstants.OPEN_MINI_CINEMA_REWARDS_LAYER);
         }
      }
      
      private function handleTownhallHarvest(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["townhall"]);
         }
      }
      
      private function handleIfiScreen(param1:MouseEvent) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:* = null;
         var _loc3_:Object = new Object();
         if(_loc6_)
         {
            _loc3_.quest = false;
         }
         var _loc4_:* = param1.currentTarget;
         if(_loc6_)
         {
            §§push(this.settingsBar);
            if(_loc6_ || Boolean(param1))
            {
               if(§§pop().screen1 === _loc4_)
               {
                  if(!_loc5_)
                  {
                     §§push(0);
                     if(_loc5_)
                     {
                        addr446:
                     }
                  }
                  else
                  {
                     addr520:
                     §§push(7);
                     if(!_loc5_)
                     {
                        addr523:
                     }
                     else
                     {
                        addr582:
                     }
                  }
               }
               else
               {
                  §§push(this.settingsBar);
                  if(_loc6_)
                  {
                     if(§§pop().screen2 === _loc4_)
                     {
                        if(!_loc6_)
                        {
                           addr556:
                           §§push(9);
                           if(!_loc5_)
                           {
                              addr559:
                           }
                        }
                     }
                     else
                     {
                        §§push(this.settingsBar);
                        if(_loc6_ || Boolean(_loc3_))
                        {
                        }
                        addr497:
                        if(§§pop().screen7 === _loc4_)
                        {
                           if(!(_loc5_ && Boolean(this)))
                           {
                              §§push(6);
                              if(_loc6_)
                              {
                              }
                           }
                           else
                           {
                              addr574:
                              §§push(10);
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§goto(addr582);
                              }
                              else
                              {
                                 addr603:
                              }
                           }
                        }
                        else
                        {
                           §§push(this.settingsBar);
                           if(_loc6_)
                           {
                              addr515:
                              if(§§pop().screen8 === _loc4_)
                              {
                                 if(!_loc5_)
                                 {
                                    §§goto(addr520);
                                 }
                                 else
                                 {
                                    §§goto(addr574);
                                 }
                              }
                              else
                              {
                                 §§push(this.settingsBar);
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                 }
                                 addr585:
                                 if(§§pop().screen12 === _loc4_)
                                 {
                                    addr595:
                                    §§push(11);
                                    if(!(_loc5_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr603);
                                    }
                                 }
                                 else
                                 {
                                    §§push(12);
                                 }
                              }
                           }
                           if(§§pop().screen9 === _loc4_)
                           {
                              if(!_loc5_)
                              {
                                 §§push(8);
                                 if(_loc5_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                              else
                              {
                                 §§goto(addr556);
                              }
                           }
                           else
                           {
                              §§push(this.settingsBar);
                              if(_loc6_)
                              {
                                 if(§§pop().screen10 === _loc4_)
                                 {
                                    if(!_loc5_)
                                    {
                                       §§goto(addr556);
                                    }
                                    else
                                    {
                                       §§goto(addr574);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this.settingsBar);
                                    if(_loc6_ || Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr585);
                                 }
                              }
                              if(§§pop().screen11 === _loc4_)
                              {
                                 if(!_loc5_)
                                 {
                                    §§goto(addr574);
                                 }
                              }
                              else
                              {
                                 §§goto(addr585);
                                 §§push(this.settingsBar);
                              }
                              §§goto(addr595);
                           }
                        }
                     }
                  }
                  if(§§pop().screen3 === _loc4_)
                  {
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(2);
                        if(!_loc6_)
                        {
                           §§goto(addr603);
                        }
                     }
                     else
                     {
                        addr438:
                        §§push(3);
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           §§goto(addr446);
                        }
                        else
                        {
                           §§goto(addr559);
                        }
                     }
                  }
                  else
                  {
                     §§push(this.settingsBar);
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        if(§§pop().screen4 === _loc4_)
                        {
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              §§goto(addr438);
                           }
                           else
                           {
                              §§goto(addr574);
                           }
                        }
                        else
                        {
                           §§push(this.settingsBar);
                           if(_loc5_ && Boolean(this))
                           {
                           }
                           §§goto(addr515);
                        }
                     }
                     addr474:
                     if(§§pop().screen6 === _loc4_)
                     {
                        if(!_loc5_)
                        {
                           addr479:
                           §§push(5);
                           if(_loc5_ && Boolean(this))
                           {
                           }
                        }
                        else
                        {
                           §§goto(addr520);
                        }
                        §§goto(addr523);
                     }
                     else
                     {
                        §§push(this.settingsBar);
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           §§goto(addr497);
                        }
                        §§goto(addr515);
                     }
                  }
               }
               §§goto(addr608);
            }
            if(§§pop().screen5 === _loc4_)
            {
               if(!_loc5_)
               {
                  §§push(4);
                  if(_loc5_ && Boolean(param1))
                  {
                  }
               }
               else
               {
                  §§goto(addr479);
               }
            }
            else
            {
               §§push(this.settingsBar);
               if(_loc6_)
               {
                  §§goto(addr474);
               }
               §§goto(addr497);
            }
            §§goto(addr608);
         }
         §§push(1);
         if(_loc5_)
         {
            §§goto(addr559);
         }
         addr608:
         switch(§§pop())
         {
            case 0:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_)
               {
                  §§push(§§pop());
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     _loc2_ = §§pop();
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        _loc3_.screen = QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION;
                        if(_loc6_)
                        {
                           break;
                        }
                        addr77:
                        break;
                     }
                     addr296:
                     break;
                  }
                  addr91:
                  _loc2_ = §§pop();
                  if(_loc6_ || Boolean(param1))
                  {
                     _loc3_.screen = QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_KAIDEN_FRIENDS;
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        break;
                     }
                     addr227:
                     break;
                  }
                  addr331:
                  break;
               }
               addr343:
               _loc2_ = §§pop();
               addr342:
               if(_loc6_)
               {
                  addr346:
                  _loc3_.feature = QuestGFXIDLayerConstants.BIG_FEATURE_SUBLEVEL;
                  if(!(_loc5_ && Boolean(this)))
                  {
                     addr357:
                  }
               }
               break;
            case 1:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_ || Boolean(param1))
               {
                  §§push(§§pop());
                  if(_loc6_)
                  {
                     _loc2_ = §§pop();
                     if(!_loc5_)
                     {
                        _loc3_.screen = QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_KAIDEN;
                        if(!_loc5_)
                        {
                           §§goto(addr77);
                        }
                        else
                        {
                           addr290:
                           _loc3_.screen = QuestGFXIDLayerConstants.CHARACTER_SARIKA_INTRODUCTION;
                           if(!_loc5_)
                           {
                              §§goto(addr296);
                           }
                        }
                     }
                     else
                     {
                        addr216:
                        _loc3_.feature = QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SECURITY_DEVICES;
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§goto(addr227);
                        }
                     }
                  }
                  else
                  {
                     addr256:
                     §§push(§§pop());
                     if(!_loc5_)
                     {
                        addr259:
                        _loc2_ = §§pop();
                        if(_loc6_)
                        {
                           addr262:
                           _loc3_.screen = QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_POLICECHIEF;
                           if(!(_loc5_ && Boolean(this)))
                           {
                              addr273:
                           }
                           break;
                        }
                     }
                     else
                     {
                        addr279:
                        §§push(§§pop());
                        if(_loc6_ || Boolean(_loc3_))
                        {
                           addr287:
                           _loc2_ = §§pop();
                           if(_loc6_)
                           {
                              §§goto(addr290);
                           }
                           break;
                        }
                     }
                  }
                  §§goto(addr357);
               }
               else
               {
                  addr314:
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     addr317:
                     _loc2_ = §§pop();
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        _loc3_.feature = QuestGFXIDLayerConstants.BIG_FEATURE_PRODUCTION_POINTS;
                        if(!_loc5_)
                        {
                           §§goto(addr331);
                        }
                        break;
                     }
                  }
                  else
                  {
                     §§goto(addr342);
                  }
                  §§goto(addr346);
               }
            case 2:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§push(§§pop());
                  if(_loc6_)
                  {
                     §§goto(addr91);
                  }
                  else
                  {
                     addr157:
                     _loc2_ = §§pop();
                     if(_loc6_)
                     {
                        _loc3_.feature = QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SECURITY_GRADES;
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           break;
                        }
                        §§goto(addr273);
                     }
                  }
                  §§goto(addr227);
               }
               else
               {
                  §§goto(addr317);
               }
            case 3:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§push(§§pop());
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     _loc2_ = §§pop();
                     if(_loc6_ || Boolean(this))
                     {
                        _loc3_.screen = QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_EDUCATION;
                        if(!_loc5_)
                        {
                           break;
                        }
                     }
                  }
                  else
                  {
                     §§goto(addr259);
                  }
                  §§goto(addr262);
               }
               else
               {
                  §§goto(addr157);
               }
            case 4:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     §§goto(addr157);
                  }
                  else
                  {
                     §§goto(addr287);
                  }
               }
               else
               {
                  addr233:
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     _loc2_ = §§pop();
                     if(_loc6_)
                     {
                        _loc3_.screen = QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_POLICE;
                        if(_loc6_)
                        {
                           addr245:
                           break;
                        }
                     }
                     else
                     {
                        §§goto(addr262);
                     }
                  }
                  else
                  {
                     §§goto(addr317);
                  }
                  §§goto(addr346);
               }
               §§goto(addr357);
            case 5:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(_loc6_)
                  {
                     _loc2_ = §§pop();
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        _loc3_.feature = QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SUCCESS_CHANCE;
                        if(_loc5_)
                        {
                           §§goto(addr245);
                        }
                     }
                     break;
                  }
                  §§goto(addr259);
               }
               else
               {
                  §§goto(addr233);
               }
               §§goto(addr357);
            case 6:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     _loc2_ = §§pop();
                     if(_loc6_)
                     {
                        §§goto(addr216);
                     }
                     else
                     {
                        §§goto(addr296);
                     }
                  }
                  else
                  {
                     §§goto(addr279);
                  }
                  §§goto(addr346);
               }
               else
               {
                  §§goto(addr259);
               }
            case 7:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_)
               {
                  §§goto(addr233);
               }
               else
               {
                  §§goto(addr259);
               }
            case 8:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§goto(addr256);
               }
               else
               {
                  §§goto(addr317);
               }
            case 9:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(!_loc5_)
               {
                  §§goto(addr279);
               }
               else
               {
                  §§goto(addr314);
               }
            case 10:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§goto(addr314);
               }
               §§goto(addr343);
            case 11:
               §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
               if(_loc5_ && Boolean(param1))
               {
               }
               §§goto(addr343);
         }
         sendNotification(_loc2_,_loc3_);
      }
      
      private function handleShutdown(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["shutdown"]);
         }
      }
      
      private function handleTraceProfButton(param1:MouseEvent) : void
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc3_:ProfessionalDTO = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc6_:* = null;
         var _loc7_:* = null;
         var _loc8_:ProfessionalAttributeDTO = null;
         var _loc2_:ProfessionalProxy = facade.retrieveProxy(ProfessionalProxy.NAME) as ProfessionalProxy;
         for each(_loc3_ in _loc2_.allAvailableProfessionals)
         {
            if(!(_loc14_ && Boolean(param1)))
            {
               §§push(_loc3_.gender);
               if(_loc13_ || Boolean(param1))
               {
                  if(§§pop())
                  {
                     if(_loc13_ || Boolean(this))
                     {
                        §§push("male");
                        if(_loc13_ || Boolean(param1))
                        {
                        }
                     }
                     addr274:
                     §§push(0);
                  }
                  else
                  {
                     §§push("female");
                  }
                  §§push(§§pop());
                  if(!(_loc14_ && Boolean(_loc2_)))
                  {
                     _loc4_ = §§pop();
                     if(!_loc14_)
                     {
                        §§push(ResourceManager.getInstance());
                        if(!_loc14_)
                        {
                           addr157:
                           §§push("rcl.professions.nameconvention");
                           if(!(_loc14_ && Boolean(_loc2_)))
                           {
                              §§push("");
                              if(_loc13_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!_loc14_)
                                 {
                                    §§push("rcl.professions.nameconvention.fistnamelastname");
                                    if(_loc13_)
                                    {
                                       §§push("");
                                       if(!(_loc14_ && Boolean(this)))
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(!_loc14_)
                                          {
                                             §§push(§§pop().getString(§§pop(),§§pop()));
                                             if(_loc13_ || Boolean(_loc2_))
                                             {
                                                §§push(§§pop());
                                                if(!_loc14_)
                                                {
                                                   _loc5_ = §§pop();
                                                   if(_loc13_)
                                                   {
                                                      §§push(ResourceManager.getInstance());
                                                      if(_loc13_)
                                                      {
                                                      }
                                                      addr226:
                                                      addr221:
                                                      §§push("rcl.professions.surnames.");
                                                      if(_loc13_)
                                                      {
                                                         addr225:
                                                         §§push(§§pop() + _loc4_);
                                                      }
                                                      §§push("rcl.professions.surnames.");
                                                      if(_loc13_ || Boolean(_loc2_))
                                                      {
                                                         addr234:
                                                         §§push(§§pop() + _loc4_);
                                                         if(_loc14_ && Boolean(this))
                                                         {
                                                         }
                                                      }
                                                      addr255:
                                                      §§push(§§pop().getString(§§pop(),§§pop()));
                                                      if(!_loc14_)
                                                      {
                                                         addr258:
                                                         §§push(§§pop());
                                                      }
                                                      _loc7_ = §§pop();
                                                      if(_loc14_ && Boolean(_loc2_))
                                                      {
                                                         continue;
                                                      }
                                                      §§goto(addr274);
                                                   }
                                                }
                                                addr216:
                                                _loc6_ = §§pop();
                                                if(_loc13_)
                                                {
                                                }
                                                §§goto(addr274);
                                             }
                                          }
                                          addr205:
                                          §§push(§§pop().getString(§§pop(),§§pop()));
                                          if(_loc14_ && Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr216);
                                       }
                                       addr244:
                                       §§push(§§pop() + §§pop());
                                       if(_loc13_ || Boolean(_loc2_))
                                       {
                                          addr254:
                                          §§push(§§pop() + _loc3_.surname);
                                       }
                                       §§goto(addr255);
                                    }
                                    addr182:
                                    §§push(".");
                                    if(!_loc14_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc13_)
                                       {
                                          addr188:
                                          §§push(_loc3_.name);
                                          if(!(_loc14_ && Boolean(_loc2_)))
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc13_ || Boolean(_loc3_))
                                             {
                                                §§goto(addr205);
                                             }
                                          }
                                          §§goto(addr254);
                                       }
                                       §§goto(addr234);
                                    }
                                    §§goto(addr244);
                                 }
                                 addr168:
                                 §§push("rcl.professions.firstnames.");
                                 if(_loc13_)
                                 {
                                    §§push(_loc4_);
                                    if(_loc13_ || Boolean(_loc2_))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc13_)
                                       {
                                          §§goto(addr182);
                                       }
                                       §§goto(addr254);
                                    }
                                    §§goto(addr234);
                                 }
                                 §§goto(addr188);
                              }
                              §§goto(addr244);
                              §§push(".");
                           }
                           §§push(_loc4_);
                           if(_loc13_)
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc13_ || Boolean(param1))
                              {
                                 §§goto(addr168);
                              }
                              §§goto(addr226);
                           }
                           §§goto(addr225);
                        }
                        §§push("rcl.professions.firstnames.");
                        if(!_loc14_)
                        {
                           §§goto(addr157);
                        }
                        §§goto(addr225);
                     }
                     §§goto(addr221);
                     §§push(ResourceManager.getInstance());
                  }
                  §§push(§§pop());
                  if(_loc13_)
                  {
                     §§goto(addr216);
                  }
                  §§goto(addr258);
               }
               var _loc11_:* = §§pop();
               if(!_loc14_)
               {
                  for each(_loc8_ in _loc3_.attributes)
                  {
                  }
               }
            }
         }
      }
      
      private function handleUpdateData(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["login"]);
         }
      }
      
      private function handleGetEmergency(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["emergency",this.settingsBar.emergencyInput.text]);
         }
      }
      
      private function kaxtest(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            sendNotification(ApplicationNotificationConstants.KAX_TEST,true);
         }
      }
      
      private function handleRemoveStreets(param1:MouseEvent) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc4_:IObject3D = null;
         var _loc5_:IPlaneObject = null;
         var _loc2_:int = 0;
         if(!(_loc8_ && Boolean(this)))
         {
            this.enableSpawnProxy(false);
            if(_loc9_)
            {
               sendNotification(ApplicationNotificationConstants.REMOVE_ALL_URBIES);
            }
         }
         var _loc3_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         if(_loc9_)
         {
            _loc3_.pathwalkManager.terrain.map.setAllTilesUnusable();
         }
         for each(_loc4_ in this._playfieldObjects.objectList)
         {
            if(!(_loc4_ is IPlaneObject))
            {
               continue;
            }
            _loc5_ = _loc4_ as IPlaneObject;
            §§push(Boolean(_loc5_));
            if(!(_loc8_ && Boolean(_loc2_)))
            {
               if(§§pop())
               {
                  if(_loc9_ || Boolean(this))
                  {
                  }
               }
               addr111:
               if(!§§pop())
               {
                  continue;
               }
               if(_loc9_)
               {
                  addr116:
                  (_loc5_.objectVo as IFloaterObjectVo).informationFloaterPhase = (_loc5_.objectVo as PlaneObjectVo).getDestructionPhase();
                  if(_loc9_ || Boolean(this))
                  {
                  }
                  TweenMax.delayedCall(_loc2_ / 10,sendNotification,[ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_DESTROY_GROUND,_loc5_]);
                  addr134:
                  continue;
               }
               _loc2_++;
               if(!_loc9_)
               {
                  continue;
               }
               §§goto(addr134);
            }
            §§pop();
            if(!_loc9_)
            {
               continue;
            }
            §§push(_loc5_.objectVo);
            if(_loc9_)
            {
               §§goto(addr111);
               §§push(Boolean(§§pop().configPlayfieldItemVo.destroyable));
            }
            §§goto(addr116);
         }
         if(!(_loc8_ && Boolean(_loc2_)))
         {
            TweenMax.delayedCall(_loc2_ / 10,this.enableSpawnProxy,[true]);
         }
      }
      
      private function enableSpawnProxy(param1:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:SpawnProxy = facade.retrieveProxy(SpawnProxy.NAME) as SpawnProxy;
         if(!(_loc4_ && _loc3_))
         {
            _loc2_.enabled = param1;
         }
      }
      
      private function handleShowID(param1:MouseEvent) : void
      {
      }
      
      private function handleTutTest(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            (facade.retrieveProxy(QuestProxy.NAME) as QuestProxy).reset(QuestSystemTypeConstants.TUTORIAL);
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr49);
         }
         facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["tutorial",this.settingsBar.textinput.text]);
         addr49:
      }
      
      private function handleEventTest(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            (facade.retrieveProxy(QuestProxy.NAME) as QuestProxy).reset(QuestSystemTypeConstants.EVENT);
            if(!_loc2_)
            {
               facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["event",this.settingsBar.textinput.text]);
            }
         }
      }
      
      private function handleKeyboardDown(param1:KeyboardEvent) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:uint = param1.keyCode;
         var _loc3_:uint = 77;
         var _loc4_:uint = 70;
         if(!_loc6_)
         {
            §§push(param1.ctrlKey);
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(§§pop());
               if(!(_loc6_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(param1))
                     {
                        §§pop();
                        addr98:
                        if(_loc5_ || Boolean(param1))
                        {
                           addr167:
                           §§push(_loc2_);
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§push(_loc3_);
                              if(_loc5_ || Boolean(this))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc5_ || Boolean(this))
                                 {
                                 }
                              }
                              addr168:
                              §§push(§§pop() == §§pop());
                           }
                           §§goto(addr168);
                           §§push(_loc4_);
                        }
                        this.settingsBar.visible = !this.settingsBar.visible;
                        if(_loc6_)
                        {
                           addr172:
                           facade.sendNotification(ApplicationNotificationConstants.FLYTO_POPUP_TOGGLE_COMMAND);
                        }
                        §§goto(addr176);
                     }
                     §§goto(addr169);
                  }
                  if(§§pop())
                  {
                     if(!(_loc6_ && Boolean(_loc2_)))
                     {
                        §§goto(addr98);
                     }
                     else
                     {
                        addr166:
                        §§goto(addr167);
                        §§push(_loc2_);
                     }
                     §§goto(addr98);
                  }
                  else
                  {
                     §§push(param1.ctrlKey);
                     if(_loc5_ || Boolean(param1))
                     {
                        §§push(§§pop());
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           if(§§pop())
                           {
                              if(_loc5_)
                              {
                              }
                              §§goto(addr169);
                           }
                           addr154:
                           §§push(§§pop());
                        }
                     }
                     §§pop();
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§push(param1.altKey);
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           §§goto(addr154);
                        }
                        §§goto(addr169);
                     }
                  }
                  §§goto(addr172);
               }
               if(§§pop())
               {
                  if(_loc6_ && Boolean(_loc3_))
                  {
                  }
               }
               addr169:
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     §§goto(addr172);
                  }
               }
               addr176:
               return;
            }
            §§pop();
            if(!_loc6_)
            {
               §§goto(addr166);
            }
            §§goto(addr172);
         }
         §§goto(addr98);
      }
      
      private function enableFullLog(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ServerCommunicationProxy = facade.retrieveProxy(ServerCommunicationProxy.NAME) as ServerCommunicationProxy;
         if(_loc3_)
         {
            _loc2_.fulllog = true;
         }
      }
      
      public function get settingsBar() : SettingsBarView
      {
         return viewComponent as SettingsBarView;
      }
      
      public function kill() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.settingsBar.visible = false;
         }
      }
      
      private function getBoulder(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["boulders"]);
         }
      }
      
      private function playfieldChangeRequestHandler(param1:IndexChangeEvent) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc5_:PlayfieldLightVo = null;
         var _loc6_:PlayfieldProxy = null;
         var _loc2_:Boolean = false;
         var _loc3_:Number = param1.newIndex + 1;
         var _loc4_:CityProxy = facade.retrieveProxy(CityProxy.NAME) as CityProxy;
         for each(_loc5_ in _loc4_.city.playfields)
         {
            if(_loc5_.configId == _loc3_)
            {
               if(_loc10_ || Boolean(_loc3_))
               {
                  _loc2_ = true;
               }
               break;
            }
         }
         if(_loc10_)
         {
            if(_loc2_)
            {
               if(!_loc9_)
               {
                  _loc6_ = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
                  §§push(_loc6_ == null);
                  if(_loc10_ || Boolean(_loc3_))
                  {
                     if(!§§pop())
                     {
                        if(!(_loc9_ && Boolean(this)))
                        {
                           §§pop();
                           addr153:
                           if(_loc10_ || _loc2_)
                           {
                              §§push(_loc6_.playfieldDTO == null);
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc10_ || Boolean(_loc3_))
                     {
                        facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_LOAD,_loc3_);
                        if(_loc9_ && _loc2_)
                        {
                        }
                     }
                  }
                  else
                  {
                     facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_SWITCH_PLAYFIELD,_loc3_);
                  }
                  §§goto(addr153);
               }
            }
            else
            {
               sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_TEST,["createNewPlayfield",_loc3_]);
               if(_loc9_ && Boolean(param1))
               {
               }
            }
            §§goto(addr170);
         }
         param1.stopPropagation();
         addr170:
      }
   }
}

