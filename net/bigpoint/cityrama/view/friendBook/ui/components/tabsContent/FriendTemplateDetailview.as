package net.bigpoint.cityrama.view.friendBook.ui.components.tabsContent
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.friends.vo.CenterItemFriendDataVo;
   import net.bigpoint.cityrama.model.friends.vo.FriendVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendDetailsCenterComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.event.Friend_Action_Event;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class FriendTemplateDetailview extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _FriendTemplateDetailview_LocaLabel4:LocaLabel;
      
      public var _FriendTemplateDetailview_LocaLabel6:LocaLabel;
      
      public var _FriendTemplateDetailview_LocaLabel8:LocaLabel;
      
      private var _1480909402acceptButton:MultistateButton;
      
      private var _1781625235buttonGroup:VGroup;
      
      private var _1364013995center:FriendDetailsCenterComponent;
      
      private var _1649846058centerGroup:VGroup;
      
      private var _490397341effectsGroup:VGroup;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1594450399giftingHeader:PostitHeaderComponent;
      
      private var _1115058732headline:LocaLabel;
      
      private var _1725723944informationLabel:LocaLabel;
      
      private var _1556642751lastLoginLabel:LocaLabel;
      
      private var _336957564registeredDateLabel:LocaLabel;
      
      private var _1819087793rejectButton:MultistateButton;
      
      private var _326024711subHeaderLabel:LocaLabel;
      
      private var _781541034toalingameTimeLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:FriendVo;
      
      private var _dirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function FriendTemplateDetailview()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc1_))
         {
            §§push(null);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ && _loc1_)
                  {
                  }
                  addr107:
                  §§pop().§§slot[1] = this._FriendTemplateDetailview_bindingsSetup();
                  if(_loc4_)
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§pop().§§slot[2] = [];
                        if(!(_loc3_ && _loc2_))
                        {
                           addr126:
                           §§push(§§newactivation());
                           if(!(_loc3_ && _loc2_))
                           {
                              §§pop().§§slot[3] = this;
                              if(_loc4_ || Boolean(this))
                              {
                                 if(_watcherSetupUtil == null)
                                 {
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       addr154:
                                       §§push(§§newactivation());
                                       if(!_loc3_)
                                       {
                                          §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_friendBook_ui_components_tabsContent_FriendTemplateDetailviewWatcherSetupUtil");
                                          if(_loc4_)
                                          {
                                          }
                                          addr258:
                                          this.addEventListener("creationComplete",this.___FriendTemplateDetailview_Group1_creationComplete);
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             addr270:
                                             §§push(§§newactivation());
                                          }
                                          loop0:
                                          while(true)
                                          {
                                             §§push(§§newactivation());
                                             loop1:
                                             while(true)
                                             {
                                                §§push(§§pop().§§slot[4]);
                                                loop2:
                                                while(true)
                                                {
                                                   §§push(§§newactivation());
                                                   while(§§pop() < §§pop().§§slot[1].length)
                                                   {
                                                      Binding(bindings[i]).execute();
                                                      if(!(_loc4_ || _loc3_))
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(_loc4_ || _loc1_)
                                                      {
                                                         §§push(§§pop().§§slot[4]);
                                                         if(!(_loc3_ && _loc3_))
                                                         {
                                                            §§push(uint(§§pop() + 1));
                                                            if(!(_loc4_ || _loc3_))
                                                            {
                                                               continue loop2;
                                                            }
                                                         }
                                                         §§push(§§newactivation());
                                                         if(!_loc3_)
                                                         {
                                                            §§pop().§§slot[4] = §§pop();
                                                            if(!(_loc4_ || _loc1_))
                                                            {
                                                               break;
                                                            }
                                                            continue loop0;
                                                         }
                                                         continue;
                                                      }
                                                      continue loop1;
                                                   }
                                                   return;
                                                }
                                             }
                                          }
                                       }
                                    }
                                    addr246:
                                    this.mxmlContent = [this._FriendTemplateDetailview_VGroup1_c()];
                                    if(_loc4_ || _loc2_)
                                    {
                                       §§goto(addr258);
                                    }
                                    §§goto(addr270);
                                 }
                                 addr186:
                                 _watcherSetupUtil.setup(this,function(param1:String):*
                                 {
                                    return target[param1];
                                 },function(param1:String):*
                                 {
                                    return FriendTemplateDetailview[param1];
                                 },bindings,watchers);
                                 if(_loc4_)
                                 {
                                    mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                 }
                              }
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                              }
                           }
                           §§pop().§§slot[4] = 0;
                           §§goto(addr258);
                        }
                        addr241:
                        this.percentHeight = 100;
                        if(_loc4_)
                        {
                           §§goto(addr246);
                        }
                        §§goto(addr258);
                     }
                     addr174:
                     §§pop().§§slot[5]["init"](null);
                     if(_loc4_)
                     {
                        §§goto(addr186);
                     }
                     §§goto(addr258);
                  }
                  this.percentWidth = 100;
                  if(_loc4_)
                  {
                     §§goto(addr241);
                  }
                  §§goto(addr270);
               }
               addr71:
               this.mx_internal::_bindingsByDestination = {};
               if(_loc4_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_)
                  {
                     super();
                     if(_loc4_)
                     {
                        mx_internal::_document = this;
                        if(!(_loc3_ && _loc1_))
                        {
                           §§push(§§newactivation());
                           if(_loc4_ || _loc1_)
                           {
                              §§goto(addr107);
                           }
                           §§goto(addr174);
                        }
                     }
                     §§goto(addr270);
                  }
                  §§goto(addr258);
               }
               §§goto(addr126);
            }
            addr47:
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || Boolean(this))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     §§goto(addr71);
                  }
               }
               §§goto(addr154);
            }
            §§goto(addr258);
         }
         §§goto(addr47);
         §§push(null);
      }
      
      private static function getFormatedDateString(param1:Number, param2:String) : String
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:* = NaN;
         if(_loc4_ || Boolean(param2))
         {
            §§push(param1);
            if(_loc4_ || Boolean(param2))
            {
               §§push(60000);
               if(_loc4_ || FriendTemplateDetailview)
               {
                  §§push(60);
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(§§pop() * §§pop());
                     if(_loc4_)
                     {
                        if(§§pop() < §§pop())
                        {
                           if(!(_loc5_ && FriendTemplateDetailview))
                           {
                              §§push(Math.floor(param1 / 60000));
                              if(!_loc5_)
                              {
                                 _loc3_ = §§pop();
                                 if(!_loc5_)
                                 {
                                    §§push(LocaUtils);
                                    §§push("rcl.booklayer.friendbook");
                                    §§push("rcl.booklayer.friendbook.");
                                    if(!(_loc5_ && Boolean(param2)))
                                    {
                                       §§push(§§pop() + param2);
                                       if(_loc5_ && Boolean(param1))
                                       {
                                       }
                                       addr89:
                                       §§push(§§pop().getString(§§pop(),§§pop(),[_loc3_]));
                                       if(!(_loc5_ && Boolean(param2)))
                                       {
                                          return §§pop();
                                       }
                                    }
                                    §§goto(addr89);
                                    §§push(§§pop() + "Minutes");
                                 }
                                 else
                                 {
                                    addr237:
                                    §§push(LocaUtils);
                                    §§push("rcl.booklayer.friendbook");
                                    §§push("rcl.booklayer.friendbook.");
                                    if(!_loc5_)
                                    {
                                       §§push(§§pop() + param2);
                                       if(!_loc5_)
                                       {
                                          §§push(§§pop() + "Days");
                                       }
                                    }
                                    §§push(§§pop().getString(§§pop(),§§pop(),[_loc3_]));
                                    if(_loc4_ || Boolean(param2))
                                    {
                                       §§goto(addr258);
                                    }
                                 }
                              }
                              else
                              {
                                 addr274:
                                 §§push(60000);
                                 if(!_loc5_)
                                 {
                                    addr277:
                                    §§push(60);
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       addr285:
                                       §§push(§§pop() * §§pop());
                                       if(_loc4_ || Boolean(_loc3_))
                                       {
                                          §§push(24);
                                          if(_loc4_)
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(_loc4_)
                                             {
                                                §§push(7);
                                                if(!(_loc5_ && FriendTemplateDetailview))
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(!_loc5_)
                                                   {
                                                      §§push(4);
                                                      if(_loc4_ || Boolean(param1))
                                                      {
                                                      }
                                                      §§goto(addr551);
                                                   }
                                                   §§goto(addr523);
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(_loc4_)
                                                {
                                                   addr328:
                                                   if(§§pop() < §§pop())
                                                   {
                                                      if(_loc4_)
                                                      {
                                                         §§push(Math.floor(param1 / (60000 * 60 * 24 * 7)));
                                                         if(_loc4_ || FriendTemplateDetailview)
                                                         {
                                                            addr350:
                                                            _loc3_ = §§pop();
                                                            if(!(_loc5_ && Boolean(param1)))
                                                            {
                                                               addr358:
                                                               §§push(LocaUtils);
                                                               §§push("rcl.booklayer.friendbook");
                                                               §§push("rcl.booklayer.friendbook.");
                                                               if(!_loc5_)
                                                               {
                                                                  §§push(§§pop() + param2);
                                                                  if(_loc5_)
                                                                  {
                                                                  }
                                                                  addr369:
                                                                  §§push(§§pop().getString(§§pop(),§§pop(),[_loc3_]));
                                                                  if(_loc4_ || Boolean(_loc3_))
                                                                  {
                                                                     return §§pop();
                                                                  }
                                                                  §§goto(addr491);
                                                               }
                                                               §§goto(addr369);
                                                               §§push(§§pop() + "Weeks");
                                                            }
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(param1);
                                                      if(_loc4_ || Boolean(param2))
                                                      {
                                                      }
                                                   }
                                                   addr502:
                                                   addr504:
                                                   addr503:
                                                   §§push(60000 * 60);
                                                   if(!(_loc5_ && Boolean(param2)))
                                                   {
                                                      addr512:
                                                      §§push(24);
                                                      if(_loc4_ || FriendTemplateDetailview)
                                                      {
                                                         addr520:
                                                         §§push(§§pop() * §§pop());
                                                         if(!_loc5_)
                                                         {
                                                            addr523:
                                                            §§push(7);
                                                            if(_loc4_ || FriendTemplateDetailview)
                                                            {
                                                            }
                                                            §§goto(addr551);
                                                         }
                                                      }
                                                      §§goto(addr551);
                                                   }
                                                   addr539:
                                                   §§push(4);
                                                   if(!(_loc5_ && Boolean(_loc3_)))
                                                   {
                                                      addr547:
                                                      §§push(§§pop() * §§pop());
                                                      if(!_loc5_)
                                                      {
                                                         §§push(12);
                                                      }
                                                   }
                                                   addr551:
                                                   §§goto(addr552);
                                                }
                                                addr552:
                                                if(§§pop() >= §§pop() * §§pop())
                                                {
                                                   if(!(_loc5_ && Boolean(param2)))
                                                   {
                                                      addr576:
                                                      _loc3_ = Math.floor(param1 / (60000 * 60 * 24 * 7 * 4 * 12));
                                                      if(_loc4_ || Boolean(param2))
                                                      {
                                                      }
                                                   }
                                                }
                                                return "";
                                             }
                                             addr442:
                                             §§push(12);
                                             if(!_loc5_)
                                             {
                                                addr445:
                                                §§push(§§pop() * §§pop());
                                                if(_loc4_)
                                                {
                                                }
                                                §§goto(addr512);
                                             }
                                             §§goto(addr547);
                                          }
                                          addr531:
                                          §§push(§§pop() * §§pop());
                                          if(_loc4_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr539);
                                          }
                                          §§goto(addr551);
                                       }
                                       addr448:
                                       if(§§pop() < §§pop())
                                       {
                                          if(!_loc5_)
                                          {
                                             §§push(Math.floor(param1 / (60000 * 60 * 24 * 7 * 4)));
                                             if(_loc4_ || Boolean(param2))
                                             {
                                                addr472:
                                                _loc3_ = §§pop();
                                                if(_loc5_)
                                                {
                                                }
                                             }
                                             §§goto(addr502);
                                          }
                                          §§goto(addr551);
                                       }
                                       §§push(param1);
                                       if(_loc4_)
                                       {
                                          §§goto(addr502);
                                       }
                                       §§goto(addr576);
                                    }
                                 }
                                 addr403:
                                 §§push(60);
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr504);
                              }
                              §§goto(addr610);
                           }
                           §§push(LocaUtils);
                           §§push("rcl.booklayer.friendbook");
                           §§push("rcl.booklayer.friendbook.");
                           if(_loc4_)
                           {
                              §§push(§§pop() + param2);
                              if(_loc4_)
                              {
                              }
                              addr486:
                              §§push(§§pop().getString(§§pop(),§§pop(),[_loc3_]));
                              if(_loc4_)
                              {
                                 addr491:
                                 return §§pop();
                              }
                              §§goto(addr610);
                           }
                           §§goto(addr486);
                           §§push(§§pop() + "Months");
                        }
                        else
                        {
                           §§push(param1);
                           if(!(_loc5_ && FriendTemplateDetailview))
                           {
                              §§push(60000);
                              if(_loc4_)
                              {
                                 §§push(60);
                                 if(_loc4_)
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(_loc4_)
                                    {
                                       §§push(24);
                                       if(!_loc5_)
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(!(_loc5_ && Boolean(param1)))
                                          {
                                             if(§§pop() < §§pop())
                                             {
                                                if(!_loc5_)
                                                {
                                                   §§push(Math.floor(param1 / (60000 * 60)));
                                                   if(_loc5_ && FriendTemplateDetailview)
                                                   {
                                                   }
                                                   §§goto(addr350);
                                                }
                                             }
                                             addr175:
                                             §§push(param1);
                                             if(_loc4_)
                                             {
                                                §§push(60000);
                                                if(_loc5_ && Boolean(_loc3_))
                                                {
                                                }
                                             }
                                             §§goto(addr502);
                                          }
                                          addr192:
                                          §§push(24);
                                          if(!_loc5_)
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(_loc4_)
                                             {
                                                §§push(7);
                                                if(!_loc5_)
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(_loc4_ || Boolean(param1))
                                                   {
                                                   }
                                                }
                                                §§goto(addr520);
                                             }
                                             §§goto(addr442);
                                          }
                                          §§goto(addr445);
                                       }
                                       §§goto(addr551);
                                    }
                                    §§goto(addr328);
                                 }
                                 §§goto(addr285);
                              }
                              §§goto(addr277);
                           }
                        }
                        §§push(60000);
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           §§goto(addr403);
                        }
                        §§goto(addr503);
                     }
                     if(§§pop() < §§pop())
                     {
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           §§push(Math.floor(param1 / (60000 * 60 * 24)));
                           if(_loc4_)
                           {
                              _loc3_ = §§pop();
                              if(!(_loc5_ && FriendTemplateDetailview))
                              {
                                 §§goto(addr237);
                              }
                              else
                              {
                                 §§goto(addr358);
                              }
                           }
                           else
                           {
                              §§goto(addr472);
                           }
                           §§goto(addr610);
                        }
                        §§goto(addr576);
                     }
                     else
                     {
                        §§push(param1);
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           §§goto(addr274);
                        }
                     }
                     §§goto(addr328);
                  }
                  §§push(§§pop() * §§pop());
                  if(!(_loc5_ && FriendTemplateDetailview))
                  {
                     §§push(24);
                     if(_loc4_)
                     {
                        §§push(§§pop() * §§pop());
                        if(_loc4_)
                        {
                           §§push(7);
                           if(_loc4_ || Boolean(param1))
                           {
                           }
                           §§goto(addr531);
                        }
                        §§goto(addr512);
                     }
                     §§push(§§pop() * §§pop());
                     if(!_loc5_)
                     {
                        §§push(4);
                        if(!_loc5_)
                        {
                           §§push(§§pop() * §§pop());
                           if(!(_loc5_ && FriendTemplateDetailview))
                           {
                              §§goto(addr442);
                           }
                           §§goto(addr523);
                        }
                        §§goto(addr531);
                     }
                     §§goto(addr448);
                  }
                  §§goto(addr551);
               }
               §§push(60);
               if(_loc4_)
               {
                  §§push(§§pop() * §§pop());
                  if(_loc4_)
                  {
                     §§goto(addr192);
                  }
                  §§goto(addr328);
               }
               §§goto(addr285);
            }
            _loc3_ = §§pop();
            if(_loc4_)
            {
               §§push(LocaUtils);
               §§push("rcl.booklayer.friendbook");
               §§push("rcl.booklayer.friendbook.");
               if(_loc4_)
               {
                  §§push(§§pop() + param2);
                  if(_loc4_)
                  {
                  }
                  addr167:
                  §§push(§§pop().getString(§§pop(),§§pop(),[_loc3_]));
                  if(_loc4_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr167);
               §§push(§§pop() + "Houres");
            }
            else
            {
               §§goto(addr175);
            }
            addr258:
            return §§pop();
         }
         §§push(LocaUtils);
         §§push("rcl.booklayer.friendbook");
         §§push("rcl.booklayer.friendbook.");
         if(!(_loc5_ && Boolean(param1)))
         {
            §§push(§§pop() + param2);
            if(_loc4_)
            {
               §§push(§§pop() + "Years");
            }
         }
         addr610:
         §§pop().getString(§§pop(),§§pop(),[_loc3_]);
         return §§pop();
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            FriendTemplateDetailview._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.informationLabel.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invitePlayerInformation");
            if(!(_loc3_ && Boolean(param1)))
            {
               this.headline.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invitePlayerDetails");
               if(!(_loc3_ && _loc3_))
               {
                  this.flavorText.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invite_flavor");
                  §§goto(addr169);
               }
               this.setupCenter();
               if(_loc3_)
               {
               }
               §§goto(addr169);
            }
            this.updateAll();
            addr169:
            if(!(_loc3_ && _loc2_))
            {
               this.giftingHeader.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteGifting");
               if(_loc2_)
               {
                  this.subHeaderLabel.text = LocaUtils.getString("rcl.booklayer.treasury","rcl.booklayer.treasury.comingsoon");
                  if(_loc2_)
                  {
                     §§push(this.acceptButton);
                     if(_loc2_)
                     {
                        addr134:
                        §§push(LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invitePendingButtonAccept"));
                        if(_loc2_ || Boolean(param1))
                        {
                           §§pop().label = §§pop();
                           if(!_loc3_)
                           {
                              §§push(this.rejectButton);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 addr155:
                                 §§push(LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invitePendingButtonReject"));
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§pop().label = §§pop();
                                    if(_loc2_)
                                    {
                                    }
                                    addr149:
                                    §§push(this.rejectButton);
                                 }
                                 §§pop().toolTip = §§pop();
                                 if(_loc2_ || Boolean(param1))
                                 {
                                 }
                              }
                              §§goto(addr155);
                              §§push(LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.frienddetail.decline"));
                           }
                        }
                        §§pop().toolTip = §§pop();
                        if(_loc2_ || _loc2_)
                        {
                           §§goto(addr149);
                        }
                     }
                     addr130:
                     §§goto(addr134);
                     §§push(LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.frienddetail.accept"));
                  }
               }
            }
            return;
         }
         §§goto(addr130);
         §§push(this.acceptButton);
      }
      
      public function setData(param1:FriendVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(RandomUtilities.isUnEqual(this._data,param1))
            {
               if(_loc3_ || Boolean(this))
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                     this._dirty = true;
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
                  addr153:
                  invalidateProperties();
                  addr109:
               }
            }
            §§goto(addr155);
         }
         if(this._data.status == FriendVo.PENDING)
         {
            if(_loc3_)
            {
               §§push(this.flavorText);
               if(_loc3_ || _loc2_)
               {
                  §§push(LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteDetailPending_flavor"));
                  if(!(_loc2_ && _loc3_))
                  {
                     §§pop().text = §§pop();
                     if(!(_loc3_ || _loc2_))
                     {
                        this.buttonGroup.visible = false;
                        addr124:
                        if(_loc3_ || _loc2_)
                        {
                           addr142:
                           this.centerGroup.verticalAlign = "middle";
                           if(_loc3_ || Boolean(this))
                           {
                              §§goto(addr153);
                           }
                        }
                     }
                  }
                  §§goto(addr155);
               }
               addr116:
               §§pop().text = §§pop();
               if(!(_loc2_ && Boolean(param1)))
               {
                  §§goto(addr124);
               }
               §§goto(addr155);
            }
            this.buttonGroup.visible = true;
            if(!(_loc2_ && _loc2_))
            {
               this.centerGroup.verticalAlign = "top";
               if(!_loc2_)
               {
                  §§goto(addr109);
               }
            }
            else
            {
               §§goto(addr142);
            }
            addr155:
            return;
         }
         §§push(this.flavorText);
         §§goto(addr116);
         §§push(LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteDetail_flavor"));
      }
      
      private function updateAll() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.setTooltips();
         }
      }
      
      public function get data() : FriendVo
      {
         return this._data;
      }
      
      private function setTooltips() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            addr72:
            §§push(this.center);
            if(_loc1_ || _loc1_)
            {
               §§push("tooltipLeftScroll");
               if(_loc1_ || _loc1_)
               {
                  §§push(LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.pending.previous"));
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     if(_loc1_ || _loc2_)
                     {
                     }
                     §§goto(addr78);
                  }
                  §§goto(addr77);
               }
               addr73:
               addr77:
               §§pop().setStyle(§§pop(),§§pop());
               addr78:
               return;
               §§push(LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.pending.next"));
            }
            §§goto(addr73);
            §§push("tooltipRightScroll");
         }
         §§goto(addr72);
         §§push(this.center);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Date = null;
         if(!_loc3_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               §§push(this._dirty);
               if(_loc2_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr44:
                     if(!§§pop())
                     {
                     }
                     §§goto(addr157);
                  }
               }
               §§pop();
               if(_loc2_)
               {
               }
            }
            _loc1_ = new Date();
            if(_loc2_ || _loc2_)
            {
               this.registeredDateLabel.text = getFormatedDateString(_loc1_.time - this._data.accountCreatedDate * 1000,"playerInfoRegisteredDate");
               if(_loc2_ || Boolean(this))
               {
                  this.lastLoginLabel.text = getFormatedDateString(_loc1_.time - this._data.lastLoginDate * 1000,"playerInfoLastLoginDate");
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr150:
                  this.updateAll();
                  if(!_loc3_)
                  {
                     addr154:
                     this._dirty = false;
                  }
                  §§goto(addr157);
               }
               addr142:
               this.setupCenter();
               if(!_loc3_)
               {
                  this.setTooltips();
                  if(_loc2_)
                  {
                  }
                  addr157:
                  return;
               }
               §§goto(addr150);
            }
            §§push(this.toalingameTimeLabel);
            §§push(§§findproperty(getFormatedDateString));
            §§push(this._data.lastLoginDate);
            if(!_loc3_)
            {
               §§push(§§pop() * 1000);
               if(_loc3_ && _loc3_)
               {
               }
               addr137:
               §§pop().text = §§pop().getFormatedDateString(§§pop(),"playerInfoTotalDate");
               if(_loc2_)
               {
                  §§goto(addr142);
               }
               §§goto(addr154);
            }
            §§push(this._data.accountCreatedDate);
            if(_loc2_)
            {
               §§push(§§pop() * 1000);
            }
            §§goto(addr137);
            §§push(§§pop() - §§pop());
         }
         §§goto(addr44);
         §§push(Boolean(this._data));
      }
      
      private function acceptEvent() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Friend_Action_Event = new Friend_Action_Event(Friend_Action_Event.ACCEPT_FRIEND_EVENT,true);
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.friendVo = this.center.centerItem.data as FriendVo;
            if(_loc3_)
            {
            }
            §§goto(addr88);
         }
         dispatchEvent(_loc1_);
         if(_loc2_)
         {
            this._data.status = FriendVo.FINISHED;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               this.buttonGroup.visible = false;
               if(_loc3_)
               {
               }
            }
            this.flavorText.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invite_flavor");
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr88);
            }
            §§goto(addr99);
         }
         addr88:
         this.buttonGroup.visible = false;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr99:
            this.centerGroup.verticalAlign = "middle";
         }
      }
      
      private function rejectEvent() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Friend_Action_Event = new Friend_Action_Event(Friend_Action_Event.REJECT_FRIEND_EVENT,true);
         if(_loc3_)
         {
            _loc1_.friendVo = this.center.centerItem.data as FriendVo;
            if(_loc3_ || _loc3_)
            {
               dispatchEvent(_loc1_);
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            this._data.status = FriendVo.FINISHED;
            if(!_loc2_)
            {
               this.buttonGroup.visible = false;
               if(_loc3_)
               {
                  this.flavorText.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invite_flavor");
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr99);
            }
         }
         this.buttonGroup.visible = false;
         if(_loc3_)
         {
            this.centerGroup.verticalAlign = "middle";
         }
         addr99:
      }
      
      private function setupCenter() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CenterItemFriendDataVo = new CenterItemFriendDataVo();
         if(_loc3_ || _loc3_)
         {
            _loc1_.friendVO = this._data;
            if(_loc3_)
            {
               _loc1_.showButton = true;
               if(_loc3_)
               {
                  _loc1_.buyEnabled = true;
                  if(_loc3_ || _loc2_)
                  {
                     this.center.data = _loc1_;
                  }
               }
            }
         }
      }
      
      private function _FriendTemplateDetailview_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = -10;
            if(!_loc3_)
            {
               _loc1_.right = 30;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                     _loc1_.verticalAlign = "top";
                     if(!_loc3_)
                     {
                        _loc1_.horizontalAlign = "center";
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.mxmlContent = [this._FriendTemplateDetailview_LocaLabel1_i(),this._FriendTemplateDetailview_HGroup1_c()];
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr90);
         }
         _loc1_.document = this;
         addr90:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.width = 600;
            if(_loc2_)
            {
               _loc1_.styleName = "flavorText";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc3_)
                  {
                     _loc1_.id = "flavorText";
                     if(_loc2_)
                     {
                     }
                     addr78:
                     BindingManager.executeBindings(this,"flavorText",this.flavorText);
                  }
               }
               addr63:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr73:
                  this.flavorText = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
            §§goto(addr78);
         }
         §§goto(addr73);
      }
      
      private function _FriendTemplateDetailview_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.mxmlContent = [this._FriendTemplateDetailview_VGroup2_c(),this._FriendTemplateDetailview_VGroup5_i(),this._FriendTemplateDetailview_VGroup7_i()];
               addr52:
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr80);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
            §§goto(addr52);
         }
         addr80:
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 240;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 300;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.left = 0;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr85);
            }
            _loc1_.bottom = 25;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
         }
         _loc1_.mxmlContent = [this._FriendTemplateDetailview_Group2_c()];
         if(_loc2_)
         {
            addr85:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  addr95:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr95);
      }
      
      private function _FriendTemplateDetailview_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._FriendTemplateDetailview_BriskImageDynaLib1_c(),this._FriendTemplateDetailview_VGroup3_c(),this._FriendTemplateDetailview_BriskMCDynaLib1_c()];
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "quadrillepaper_informations";
               if(_loc3_)
               {
               }
            }
            §§goto(addr46);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr46);
            }
         }
         addr46:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.paddingLeft = 18;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr108);
         }
         _loc1_.paddingTop = 6;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
            }
            §§goto(addr108);
         }
         _loc1_.gap = 2;
         if(_loc2_)
         {
            _loc1_.width = 204;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._FriendTemplateDetailview_Group3_c(),this._FriendTemplateDetailview_LocaLabel2_i(),this._FriendTemplateDetailview_LocaLabel3_i(),this._FriendTemplateDetailview_BriskImageDynaLib2_c(),this._FriendTemplateDetailview_Group4_c(),this._FriendTemplateDetailview_VGroup4_c()];
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr105);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr105:
               _loc1_.document = this;
               §§goto(addr108);
            }
         }
         addr108:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.height = 16;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc3_)
            {
               _loc1_.styleName = "friendPaperSubHeadlineSmall";
               if(_loc2_)
               {
               }
               addr89:
               BindingManager.executeBindings(this,"informationLabel",this.informationLabel);
            }
            §§goto(addr95);
         }
         _loc1_.text = "HEADLINE";
         if(!_loc3_)
         {
            _loc1_.setStyle("paddingBottom",4);
            if(!_loc3_)
            {
               _loc1_.id = "informationLabel";
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr95);
                     }
                  }
               }
            }
            §§goto(addr89);
         }
         this.informationLabel = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_)
            {
               _loc1_.styleName = "friendPaperHeadline";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.text = "Headline";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.id = "headline";
                     if(_loc3_)
                     {
                     }
                  }
                  addr83:
                  this.headline = _loc1_;
                  if(!(_loc3_ && _loc3_))
                  {
                     addr93:
                     BindingManager.executeBindings(this,"headline",this.headline);
                  }
               }
               addr78:
               _loc1_.document = this;
               if(_loc2_)
               {
                  §§goto(addr83);
               }
               §§goto(addr93);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr78);
               }
            }
            §§goto(addr83);
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 190;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr76);
         }
         _loc1_.dynaLibName = "gui_popups_paperPopup";
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaBmpSourceName = "head_line";
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.height = 16;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            _loc1_.gap = 4;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._FriendTemplateDetailview_HGroup2_c(),this._FriendTemplateDetailview_HGroup3_c(),this._FriendTemplateDetailview_HGroup4_c()];
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._FriendTemplateDetailview_LocaLabel4_i(),this._FriendTemplateDetailview_LocaLabel5_i()];
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr71);
               }
            }
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.maxDisplayedLines = 3;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.styleName = "DataGridStatisticNames";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 80;
                  if(_loc2_)
                  {
                     _loc1_.id = "_FriendTemplateDetailview_LocaLabel4";
                     if(_loc2_ || _loc2_)
                     {
                     }
                     addr76:
                     _loc1_.document = this;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr103);
                  }
               }
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr76);
         }
         addr93:
         this._FriendTemplateDetailview_LocaLabel4 = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr103);
         }
         addr103:
         BindingManager.executeBindings(this,"_FriendTemplateDetailview_LocaLabel4",this._FriendTemplateDetailview_LocaLabel4);
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.maxDisplayedLines = 3;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.styleName = "DataGridFriendStatisticValues";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 40;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.id = "registeredDateLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               this.registeredDateLabel = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            BindingManager.executeBindings(this,"registeredDateLabel",this.registeredDateLabel);
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._FriendTemplateDetailview_LocaLabel6_i(),this._FriendTemplateDetailview_LocaLabel7_i()];
               if(_loc3_)
               {
               }
               addr57:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr57);
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.maxDisplayedLines = 3;
            if(_loc2_)
            {
            }
            _loc1_.percentWidth = 80;
            §§goto(addr34);
         }
         _loc1_.styleName = "DataGridStatisticNames";
         if(!_loc3_)
         {
            §§goto(addr34);
         }
         addr34:
         if(!_loc3_)
         {
            _loc1_.id = "_FriendTemplateDetailview_LocaLabel6";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr83);
         }
         this._FriendTemplateDetailview_LocaLabel6 = _loc1_;
         if(!_loc3_)
         {
            addr83:
            BindingManager.executeBindings(this,"_FriendTemplateDetailview_LocaLabel6",this._FriendTemplateDetailview_LocaLabel6);
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel7_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.maxDisplayedLines = 3;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "DataGridFriendStatisticValues";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 40;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr105);
            }
         }
         _loc1_.id = "lastLoginLabel";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr105);
            }
            this.lastLoginLabel = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr105);
         }
         BindingManager.executeBindings(this,"lastLoginLabel",this.lastLoginLabel);
         addr105:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._FriendTemplateDetailview_LocaLabel8_i(),this._FriendTemplateDetailview_LocaLabel9_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr63:
               _loc1_.document = this;
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr63);
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel8_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 3;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr52);
         }
         _loc1_.styleName = "DataGridStatisticNames";
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 80;
            if(_loc3_)
            {
               addr52:
               _loc1_.id = "_FriendTemplateDetailview_LocaLabel8";
               if(_loc3_)
               {
                  addr64:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr79);
                     }
                  }
               }
               this._FriendTemplateDetailview_LocaLabel8 = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            addr79:
            BindingManager.executeBindings(this,"_FriendTemplateDetailview_LocaLabel8",this._FriendTemplateDetailview_LocaLabel8);
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _FriendTemplateDetailview_LocaLabel9_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 3;
            if(_loc2_)
            {
               _loc1_.styleName = "DataGridFriendStatisticValues";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 40;
                  if(!_loc3_)
                  {
                     _loc1_.id = "toalingameTimeLabel";
                     if(_loc2_)
                     {
                     }
                  }
                  addr51:
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr78:
                  BindingManager.executeBindings(this,"toalingameTimeLabel",this.toalingameTimeLabel);
               }
               §§goto(addr84);
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
            §§goto(addr51);
         }
         addr68:
         this.toalingameTimeLabel = _loc1_;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr78);
         }
         addr84:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc3_)
                  {
                     _loc1_.dynaMCSourceName = "stickytape_top";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr81);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_VGroup5_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.gap = -10;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.mxmlContent = [this._FriendTemplateDetailview_FriendDetailsCenterComponent1_i(),this._FriendTemplateDetailview_VGroup6_i()];
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        addr103:
                        this.centerGroup = _loc1_;
                        if(_loc3_)
                        {
                           BindingManager.executeBindings(this,"centerGroup",this.centerGroup);
                        }
                     }
                  }
               }
               §§goto(addr114);
            }
            _loc1_.id = "centerGroup";
            if(_loc3_)
            {
            }
            §§goto(addr114);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            addr114:
            return _loc1_;
         }
         §§goto(addr103);
      }
      
      private function _FriendTemplateDetailview_FriendDetailsCenterComponent1_i() : FriendDetailsCenterComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FriendDetailsCenterComponent = new FriendDetailsCenterComponent();
         if(_loc2_ || _loc3_)
         {
            _loc1_.id = "center";
            if(_loc3_ && _loc2_)
            {
            }
            addr68:
            this.center = _loc1_;
            if(_loc2_)
            {
               addr73:
               BindingManager.executeBindings(this,"center",this.center);
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr73);
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _FriendTemplateDetailview_VGroup6_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr104);
               }
               _loc1_.mxmlContent = [this._FriendTemplateDetailview_MultistateButton1_i(),this._FriendTemplateDetailview_MultistateButton2_i()];
               if(_loc3_ || Boolean(this))
               {
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr104);
               }
            }
            §§goto(addr93);
         }
         _loc1_.id = "buttonGroup";
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr66);
         }
         addr93:
         this.buttonGroup = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"buttonGroup",this.buttonGroup);
         }
         addr104:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "friendAdd";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.width = 204;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.imageNameLeft = "button_icon_checkmark";
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.libNameLeft = "gui_popups_FriendBook";
                     if(!_loc2_)
                     {
                        _loc1_.addEventListener("mouseUp",this.__acceptButton_mouseUp);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     _loc1_.id = "acceptButton";
                     if(_loc2_)
                     {
                     }
                     addr111:
                     BindingManager.executeBindings(this,"acceptButton",this.acceptButton);
                  }
                  §§goto(addr117);
               }
               §§goto(addr101);
            }
            §§goto(addr96);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr96:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr101:
                  this.acceptButton = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr111);
                  }
                  §§goto(addr117);
               }
               addr117:
               return _loc1_;
            }
            §§goto(addr111);
         }
         §§goto(addr101);
      }
      
      public function __acceptButton_mouseUp(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.acceptEvent();
         }
      }
      
      private function _FriendTemplateDetailview_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "abort";
            if(_loc2_ || _loc2_)
            {
               _loc1_.width = 204;
               if(_loc2_)
               {
                  _loc1_.imageNameLeft = "button_icon_no";
                  if(_loc2_)
                  {
                  }
                  addr90:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr95:
                     this.rejectButton = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"rejectButton",this.rejectButton);
               }
            }
            _loc1_.libNameLeft = "gui_popups_FriendBook";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.addEventListener("mouseUp",this.__rejectButton_mouseUp);
               if(_loc2_)
               {
                  _loc1_.id = "rejectButton";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr90);
                        }
                     }
                  }
               }
               §§goto(addr95);
            }
            §§goto(addr90);
         }
         return _loc1_;
      }
      
      public function __rejectButton_mouseUp(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.rejectEvent();
         }
      }
      
      private function _FriendTemplateDetailview_VGroup7_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 220;
            if(!_loc3_)
            {
               _loc1_.height = 290;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._FriendTemplateDetailview_StickyNoteComponent1_c()];
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.id = "effectsGroup";
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  addr80:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                     addr90:
                     this.effectsGroup = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"effectsGroup",this.effectsGroup);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr80);
               }
               §§goto(addr90);
            }
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 154;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.tapeTop = true;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr87);
               }
            }
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._FriendTemplateDetailview_Array14_c);
            if(_loc2_)
            {
            }
            §§goto(addr87);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr87);
            }
         }
         addr87:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_Array14_c() : Array
      {
         return [this._FriendTemplateDetailview_VGroup8_c(),this._FriendTemplateDetailview_MultistateButton3_c()];
      }
      
      private function _FriendTemplateDetailview_VGroup8_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr65);
         }
         _loc1_.mxmlContent = [this._FriendTemplateDetailview_PostitHeaderComponent1_i(),this._FriendTemplateDetailview_LocaLabel10_i()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr65:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.forcedstyleName = "friendPaperHeadline";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "giftingHeader";
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     addr79:
                     this.giftingHeader = _loc1_;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
                  §§goto(addr79);
               }
            }
            BindingManager.executeBindings(this,"giftingHeader",this.giftingHeader);
         }
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_LocaLabel10_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_)
            {
               _loc1_.styleName = "friendPaperSubHeadline";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr84);
            }
            _loc1_.id = "subHeaderLabel";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr73:
            this.subHeaderLabel = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"subHeaderLabel",this.subHeaderLabel);
            }
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _FriendTemplateDetailview_MultistateButton3_c() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.enabled = false;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr79:
               _loc1_.imageNameRight = "gui_popups_FriendBook";
               if(_loc3_)
               {
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        addr94:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.bottom = 8;
            if(!_loc2_)
            {
               _loc1_.width = 172;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.imageNameLeft = "button_icon_closed";
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr79);
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr94);
         }
         return _loc1_;
      }
      
      public function ___FriendTemplateDetailview_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _FriendTemplateDetailview_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || _loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc3_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr142);
               }
               addr84:
               §§push(§§pop().§§slot[1]);
               if(_loc3_ || _loc3_)
               {
                  §§push(1);
                  if(_loc3_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invitePlayerDetailsLastLogin");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"_FriendTemplateDetailview_LocaLabel6.text");
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr109);
                     }
                     §§goto(addr140);
                  }
               }
               §§goto(addr133);
               §§push(2);
            }
            §§push(§§newactivation());
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr84);
            }
            §§goto(addr109);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_ || _loc1_)
         {
            §§goto(addr84);
         }
         addr142:
         §§push(§§pop().§§slot[1]);
         if(_loc3_ || _loc1_)
         {
            addr133:
            §§push(0);
            if(_loc3_ || _loc3_)
            {
               §§pop()[§§pop()] = new Binding(this,function():String
               {
                  var _loc1_:* = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invitePlayerDetailsRegisteredDate");
                  return _loc1_ == undefined ? null : String(_loc1_);
               },null,"_FriendTemplateDetailview_LocaLabel4.text");
               if(_loc2_)
               {
               }
               addr109:
               §§push(§§newactivation());
               if(_loc2_ && _loc1_)
               {
               }
               addr141:
               §§push(§§pop().§§slot[1]);
            }
            §§pop()[§§pop()] = new Binding(this,function():String
            {
               var _loc1_:* = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invitePlayerDetailsTotalIngameTime");
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"_FriendTemplateDetailview_LocaLabel8.text");
            addr140:
            §§goto(addr141);
            §§push(§§newactivation());
         }
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptButton() : MultistateButton
      {
         return this._1480909402acceptButton;
      }
      
      public function set acceptButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1480909402acceptButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1480909402acceptButton = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonGroup() : VGroup
      {
         return this._1781625235buttonGroup;
      }
      
      public function set buttonGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1781625235buttonGroup;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr77);
         }
         this._1781625235buttonGroup = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonGroup",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get center() : FriendDetailsCenterComponent
      {
         return this._1364013995center;
      }
      
      public function set center(param1:FriendDetailsCenterComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1364013995center;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1364013995center = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get centerGroup() : VGroup
      {
         return this._1649846058centerGroup;
      }
      
      public function set centerGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1649846058centerGroup;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1649846058centerGroup = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"centerGroup",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsGroup() : VGroup
      {
         return this._490397341effectsGroup;
      }
      
      public function set effectsGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._490397341effectsGroup;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._490397341effectsGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsGroup",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684755691flavorText;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get giftingHeader() : PostitHeaderComponent
      {
         return this._1594450399giftingHeader;
      }
      
      public function set giftingHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1594450399giftingHeader;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1594450399giftingHeader = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"giftingHeader",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get headline() : LocaLabel
      {
         return this._1115058732headline;
      }
      
      public function set headline(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1115058732headline;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1115058732headline = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headline",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get informationLabel() : LocaLabel
      {
         return this._1725723944informationLabel;
      }
      
      public function set informationLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1725723944informationLabel;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1725723944informationLabel = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"informationLabel",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get lastLoginLabel() : LocaLabel
      {
         return this._1556642751lastLoginLabel;
      }
      
      public function set lastLoginLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1556642751lastLoginLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1556642751lastLoginLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lastLoginLabel",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get registeredDateLabel() : LocaLabel
      {
         return this._336957564registeredDateLabel;
      }
      
      public function set registeredDateLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._336957564registeredDateLabel;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._336957564registeredDateLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"registeredDateLabel",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get rejectButton() : MultistateButton
      {
         return this._1819087793rejectButton;
      }
      
      public function set rejectButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1819087793rejectButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rejectButton",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1819087793rejectButton = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get subHeaderLabel() : LocaLabel
      {
         return this._326024711subHeaderLabel;
      }
      
      public function set subHeaderLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._326024711subHeaderLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._326024711subHeaderLabel = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"subHeaderLabel",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get toalingameTimeLabel() : LocaLabel
      {
         return this._781541034toalingameTimeLabel;
      }
      
      public function set toalingameTimeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._781541034toalingameTimeLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._781541034toalingameTimeLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"toalingameTimeLabel",_loc2_,param1));
         addr51:
      }
   }
}

