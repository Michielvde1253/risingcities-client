package net.bigpoint.cityrama.view.emergencyBook.ui.skins
{
   import com.greensock.TweenMax;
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
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.emergencyBook.ui.components.EmergencySuccessBarComponent;
   import spark.components.Button;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class EmergencySuccessBarSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _686650417advanceBar:Group;
      
      private var _940952062blendBar:HGroup;
      
      private var _1367696671capBar:Group;
      
      private var _1747238253capBarMask:HGroup;
      
      private var _1321302782capBubble:Button;
      
      private var _1494859114capBubbleLabel:LocaLabel;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _1131509414progressBar:Group;
      
      private var _187521914stripeBar:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:EmergencySuccessBarComponent;
      
      public function EmergencySuccessBarSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc2_))
         {
            §§push(null);
            if(_loc4_ || _loc2_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(null);
                     if(_loc4_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(!(_loc3_ && _loc3_))
                        {
                           addr136:
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[2] = [];
                           if(_loc4_ || Boolean(this))
                           {
                              addr146:
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                                 §§pop().§§slot[3] = this;
                                 if(_loc4_ || _loc2_)
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 addr164:
                                 §§push(§§newactivation());
                                 if(!_loc3_)
                                 {
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_emergencyBook_ui_skins_EmergencySuccessBarSkinWatcherSetupUtil");
                                    if(_loc4_ || _loc2_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_ && _loc1_)
                                       {
                                       }
                                    }
                                    addr239:
                                    mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                    addr315:
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       addr261:
                                       this.mxmlContent = [this._EmergencySuccessBarSkin_StickyNoteComponent1_c(),this._EmergencySuccessBarSkin_Group1_c()];
                                       if(_loc4_)
                                       {
                                       }
                                       addr280:
                                       this.addEventListener("creationComplete",this.___EmergencySuccessBarSkin_SparkSkin1_creationComplete);
                                       if(_loc4_)
                                       {
                                          states = [new State({
                                             "name":"normal",
                                             "overrides":[]
                                          }),new State({
                                             "name":"disabled",
                                             "overrides":[]
                                          })];
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             addr311:
                                             §§push(§§newactivation());
                                          }
                                       }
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
                                                if(_loc3_ && Boolean(this))
                                                {
                                                   break;
                                                }
                                                §§push(§§newactivation());
                                                if(!(_loc3_ && _loc1_))
                                                {
                                                   §§push(§§pop().§§slot[4]);
                                                   if(_loc4_ || _loc1_)
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(_loc3_)
                                                      {
                                                         continue loop2;
                                                      }
                                                   }
                                                   §§push(§§newactivation());
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().§§slot[4] = §§pop();
                                                      if(_loc3_)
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
                                 addr312:
                                 §§pop().§§slot[4] = 0;
                                 §§goto(addr315);
                              }
                           }
                           this.currentState = "normal";
                           if(_loc4_ || Boolean(this))
                           {
                              §§goto(addr280);
                           }
                           §§goto(addr311);
                        }
                        addr206:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return EmergencySuccessBarSkin[param1];
                        },bindings,watchers);
                        if(_loc4_ || _loc1_)
                        {
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(!_loc3_)
                           {
                              §§goto(addr239);
                           }
                           §§goto(addr261);
                        }
                        §§goto(addr239);
                     }
                  }
               }
               addr76:
               this.mx_internal::_watchers = [];
               if(_loc4_ || _loc3_)
               {
                  this.mx_internal::_bindingsByDestination = {};
                  if(!(_loc3_ && _loc1_))
                  {
                     this.mx_internal::_bindingsBeginWithWord = {};
                     if(!_loc3_)
                     {
                        super();
                        if(_loc4_)
                        {
                           mx_internal::_document = this;
                           if(_loc4_ || _loc1_)
                           {
                           }
                           §§goto(addr146);
                        }
                        §§goto(addr206);
                     }
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§pop().§§slot[1] = this._EmergencySuccessBarSkin_bindingsSetup();
                        if(_loc4_)
                        {
                           addr128:
                           §§push(§§newactivation());
                           if(_loc4_ || _loc3_)
                           {
                           }
                           §§goto(addr312);
                        }
                     }
                     §§goto(addr136);
                  }
                  §§goto(addr239);
               }
               §§goto(addr164);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || _loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  §§goto(addr76);
               }
               §§goto(addr128);
            }
            §§goto(addr164);
         }
         §§pop().§§slot[5]["init"](null);
         if(_loc4_)
         {
            §§goto(addr206);
         }
         §§goto(addr239);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            EmergencySuccessBarSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:BriskImageDynaLib = null;
         var _loc1_:* = 53236;
         if(!_loc4_)
         {
            §§push(this.hostComponent);
            if(_loc5_ || _loc2_)
            {
               §§push("tint");
               if(!_loc4_)
               {
                  if(§§pop().getStyle(§§pop()) != null)
                  {
                     if(_loc5_)
                     {
                     }
                     addr68:
                     var _loc2_:* = 0;
                     §§goto(addr66);
                  }
                  §§goto(addr51);
               }
               addr42:
               §§push(§§pop().getStyle(§§pop()) as uint);
               if(_loc5_)
               {
                  _loc1_ = §§pop();
                  if(_loc5_)
                  {
                     addr51:
                     TweenMax.to(this.blendBar,0,{"tint":_loc1_});
                     §§goto(addr66);
                  }
                  addr66:
                  while(_loc2_ < this.stripeBar.width)
                  {
                     _loc3_ = new BriskImageDynaLib();
                     if(_loc5_ || Boolean(_loc1_))
                     {
                        _loc3_.dynaLibName = "gui_popups_emergencyBook";
                        if(!(_loc4_ && Boolean(_loc3_)))
                        {
                           _loc3_.dynaBmpSourceName = "infrabar_blocked";
                           if(_loc4_ && Boolean(_loc3_))
                           {
                              continue;
                           }
                        }
                     }
                     this.stripeBar.addElement(_loc3_);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(_loc2_);
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop() + 11);
                           if(!_loc4_)
                           {
                              §§push(§§pop());
                           }
                        }
                        _loc2_ = §§pop();
                     }
                  }
                  return;
               }
               §§goto(addr68);
            }
            addr41:
            §§goto(addr42);
            §§push("tint");
         }
         §§goto(addr41);
         §§push(this.hostComponent);
      }
      
      private function handleBubbleClicked() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            dispatchEvent(new Event(EmergencySuccessBarComponent.BUBBLE_CLICKED));
         }
      }
      
      private function _EmergencySuccessBarSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.tapeRight = true;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.tapeLeft = true;
               if(!_loc3_)
               {
                  _loc1_.styleName = "blue";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr91);
               }
               addr78:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     addr88:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr91);
            }
            _loc1_.width = 526;
            if(!_loc3_)
            {
               _loc1_.height = 80;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr88);
            }
            addr91:
            return _loc1_;
         }
         _loc1_.bottom = -6;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr78);
         }
         §§goto(addr88);
      }
      
      private function _EmergencySuccessBarSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.right = 34;
            if(_loc2_ || _loc2_)
            {
               _loc1_.left = 20;
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr85);
               }
            }
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_Group2_c(),this._EmergencySuccessBarSkin_Group3_c()];
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr85:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.bottom = 44;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
            _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_HGroup1_c(),this._EmergencySuccessBarSkin_LocaLabel1_i()];
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.left = 5;
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_BriskImageDynaLib1_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib2_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib3_c()];
         if(!_loc2_)
         {
            §§goto(addr80);
         }
         addr80:
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_left";
               if(_loc2_)
               {
               }
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_middle";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr68:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr68);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_right";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
               addr52:
               _loc1_.styleName = "emergencySuccessBarLabel";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(!_loc2_)
                  {
                     _loc1_.id = "labelDisplay";
                     if(_loc2_)
                     {
                     }
                     addr94:
                     this.labelDisplay = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr110);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     addr110:
                     return _loc1_;
                  }
                  §§goto(addr94);
               }
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr94);
            }
            BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
            §§goto(addr94);
         }
         _loc1_.left = 40;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr52);
         }
         §§goto(addr94);
      }
      
      private function _EmergencySuccessBarSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.bottom = 4;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && _loc3_)
               {
               }
               addr77:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     addr87:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_HGroup2_c(),this._EmergencySuccessBarSkin_HGroup3_i(),this._EmergencySuccessBarSkin_HGroup4_c(),this._EmergencySuccessBarSkin_HGroup6_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib16_i(),this._EmergencySuccessBarSkin_HGroup9_c(),this._EmergencySuccessBarSkin_HGroup10_c(),this._EmergencySuccessBarSkin_Group8_c(),this._EmergencySuccessBarSkin_VGroup1_c()];
         if(!_loc2_)
         {
            §§goto(addr77);
         }
         §§goto(addr87);
      }
      
      private function _EmergencySuccessBarSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.left = 20;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.right = 30;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.gap = 0;
                        if(_loc2_)
                        {
                        }
                     }
                     addr90:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
               }
            }
            _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_BriskImageDynaLib4_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib5_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib6_c()];
            if(!_loc2_)
            {
               §§goto(addr90);
            }
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_bg_left";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_bg_middle";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_bg_right";
               if(_loc2_)
               {
               }
               §§goto(addr61);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.left = 20;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.right = 30;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr84:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr89:
                     this.stripeBar = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr105);
               }
               _loc1_.verticalCenter = 0;
               if(_loc2_ && Boolean(this))
               {
               }
               addr67:
               _loc1_.id = "stripeBar";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     addr105:
                     return _loc1_;
                  }
                  §§goto(addr89);
               }
               §§goto(addr84);
            }
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               §§goto(addr67);
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"stripeBar",this.stripeBar);
         §§goto(addr84);
      }
      
      private function _EmergencySuccessBarSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.left = 20;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.right = 30;
                  if(_loc2_)
                  {
                     _loc1_.paddingLeft = 3;
                     if(_loc2_)
                     {
                        _loc1_.paddingRight = 3;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     addr85:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           addr95:
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
            §§goto(addr98);
         }
         _loc1_.verticalCenter = 0;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_Group4_i()];
            if(!_loc3_)
            {
               §§goto(addr85);
            }
            addr98:
            return _loc1_;
         }
         §§goto(addr95);
      }
      
      private function _EmergencySuccessBarSkin_Group4_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_HGroup5_c()];
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               _loc1_.id = "advanceBar";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr75);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr75:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr80:
                  this.advanceBar = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr91);
               }
               BindingManager.executeBindings(this,"advanceBar",this.advanceBar);
               §§goto(addr91);
            }
            addr91:
            return _loc1_;
         }
         §§goto(addr80);
      }
      
      private function _EmergencySuccessBarSkin_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr69:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            §§goto(addr82);
         }
         _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_BriskImageDynaLib7_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib8_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib9_c()];
         if(_loc2_ || _loc3_)
         {
            §§goto(addr69);
         }
         addr82:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.dynaBmpSourceName = "infrabar_yellow_left";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.dynaBmpSourceName = "infrabar_yellow_middle";
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            addr64:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr69);
               }
            }
            §§goto(addr69);
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_yellow_right";
               if(_loc3_)
               {
               }
               §§goto(addr58);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.left = 20;
               if(!_loc3_)
               {
                  _loc1_.right = 30;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.paddingLeft = 3;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr103);
         }
         _loc1_.paddingRight = 3;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_Group5_i()];
               if(_loc3_)
               {
               }
               addr100:
               _loc1_.document = this;
            }
            §§goto(addr103);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr100);
            }
         }
         addr103:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_HGroup7_c(),this._EmergencySuccessBarSkin_HGroup8_i()];
                  if(_loc2_)
                  {
                     _loc1_.id = "progressBar";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr88);
                  }
               }
               §§goto(addr77);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            addr77:
            this.progressBar = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr88);
         }
         BindingManager.executeBindings(this,"progressBar",this.progressBar);
         addr88:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
               }
               addr79:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr92);
            }
            _loc1_.document = this;
            addr92:
            return _loc1_;
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_BriskImageDynaLib10_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib11_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib12_c()];
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr79);
            }
         }
         §§goto(addr79);
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_left";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_middle";
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr72);
            }
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr72);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib12_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.dynaBmpSourceName = "infrabar_green_right";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_HGroup8_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_BriskImageDynaLib13_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib14_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib15_c()];
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.id = "blendBar";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr106);
            }
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr100);
            }
         }
         this.blendBar = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            addr100:
            BindingManager.executeBindings(this,"blendBar",this.blendBar);
            §§goto(addr106);
         }
         addr106:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib13_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_left";
               if(_loc2_)
               {
               }
               addr58:
               _loc1_.document = this;
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr58);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib14_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_middle";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr73);
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib15_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_right";
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib16_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "icon";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               addr58:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr68:
                  this.icon = _loc1_;
                  if(!_loc3_)
                  {
                     addr73:
                     BindingManager.executeBindings(this,"icon",this.icon);
                  }
               }
               return _loc1_;
            }
            §§goto(addr73);
         }
         §§goto(addr68);
      }
      
      private function _EmergencySuccessBarSkin_HGroup9_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.left = 20;
               if(_loc3_)
               {
               }
               _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_BriskImageDynaLib17_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib18_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib19_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib20_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib21_c()];
               §§goto(addr82);
            }
            addr72:
            _loc1_.verticalCenter = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr82);
            }
            §§goto(addr109);
         }
         _loc1_.right = 26;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr72);
         }
         _loc1_.gap = 70;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr72);
         }
         addr82:
         if(!(_loc2_ && _loc2_))
         {
            addr109:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib17_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_divider";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib18_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.dynaBmpSourceName = "infrabar_divider";
         if(_loc3_ || Boolean(this))
         {
            addr54:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr59:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib19_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_divider";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr50);
               }
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib20_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.dynaBmpSourceName = "infrabar_divider";
         if(!_loc2_)
         {
            §§goto(addr42);
         }
         addr42:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib21_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr54);
         }
         _loc1_.dynaBmpSourceName = "infrabar_divider";
         if(!_loc2_)
         {
            addr54:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr64:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _EmergencySuccessBarSkin_HGroup10_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.left = 20;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr111);
            }
            §§goto(addr62);
         }
         _loc1_.right = 30;
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalAlign = "right";
            if(_loc3_)
            {
               addr62:
               _loc1_.paddingLeft = 3;
               if(!(_loc2_ && _loc2_))
               {
                  addr72:
                  _loc1_.paddingRight = 3;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_Group6_i()];
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           §§goto(addr111);
                        }
                     }
                  }
               }
               addr111:
               _loc1_.document = this;
               return _loc1_;
            }
         }
         §§goto(addr72);
      }
      
      private function _EmergencySuccessBarSkin_Group6_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_Group7_c()];
         if(_loc3_)
         {
            _loc1_.id = "capBar";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr76);
               }
               §§goto(addr66);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr66);
            }
         }
         addr66:
         this.capBar = _loc1_;
         if(_loc3_ || _loc2_)
         {
            addr76:
            BindingManager.executeBindings(this,"capBar",this.capBar);
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_HGroup11_i(),this._EmergencySuccessBarSkin_BriskImageDynaLib24_c()];
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_HGroup11_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.paddingTop = 5;
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_BriskImageDynaLib22_c(),this._EmergencySuccessBarSkin_BriskImageDynaLib23_c()];
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.id = "capBarMask";
                        if(_loc3_)
                        {
                        }
                        §§goto(addr77);
                     }
                     §§goto(addr72);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr72:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         BindingManager.executeBindings(this,"capBarMask",this.capBarMask);
         addr77:
         this.capBarMask = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib22_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "citysquare_bar_middle";
               if(_loc3_)
               {
               }
               addr59:
               _loc1_.document = this;
            }
            §§goto(addr62);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib23_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "citysquare_bar_right";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr61);
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr58:
               _loc1_.document = this;
               §§goto(addr61);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_BriskImageDynaLib24_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "indicator";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr66);
         }
         _loc1_.dynaLibName = "gui_popups_emergencyBook";
         if(!_loc3_)
         {
            _loc1_.left = -5;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_Group8_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.right = 0;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_Button1_i()];
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         addr63:
         return _loc1_;
      }
      
      private function _EmergencySuccessBarSkin_Button1_i() : Button
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Button = new Button();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.focusEnabled = false;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr111);
         }
         _loc1_.setStyle("skinClass",EmergencySuccessBarButtonSkin);
         if(_loc2_ || Boolean(this))
         {
            _loc1_.addEventListener("click",this.__capBubble_click);
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.id = "capBubble";
               if(_loc3_ && _loc2_)
               {
               }
               addr101:
               this.capBubble = _loc1_;
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr111);
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr111);
               }
            }
            §§goto(addr101);
         }
         addr111:
         BindingManager.executeBindings(this,"capBubble",this.capBubble);
         return _loc1_;
      }
      
      public function __capBubble_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.handleBubbleClicked();
         }
      }
      
      private function _EmergencySuccessBarSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.height = 45;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.width = 45;
                  if(!_loc3_)
                  {
                     _loc1_.right = 0;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr61);
                  }
                  _loc1_.mouseEnabled = false;
                  if(!_loc3_)
                  {
                     addr61:
                     _loc1_.mouseChildren = false;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     §§goto(addr95);
                  }
               }
            }
            addr85:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  addr95:
                  _loc1_.document = this;
                  return _loc1_;
               }
            }
            §§goto(addr61);
         }
         _loc1_.mxmlContent = [this._EmergencySuccessBarSkin_LocaLabel2_i()];
         if(!_loc3_)
         {
            §§goto(addr85);
         }
         §§goto(addr61);
      }
      
      private function _EmergencySuccessBarSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.styleName = "maxSuccessChance";
               if(_loc2_)
               {
               }
            }
            _loc1_.id = "capBubbleLabel";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            this.capBubbleLabel = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"capBubbleLabel",this.capBubbleLabel);
         addr80:
         return _loc1_;
      }
      
      public function ___EmergencySuccessBarSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      private function _EmergencySuccessBarSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc2_)
                  {
                     §§push(0);
                     if(_loc3_ || _loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():DisplayObject
                        {
                           return this.capBarMask;
                        },null,"stripeBar.mask");
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(§§newactivation());
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                        addr109:
                        §§push(§§newactivation());
                        if(!_loc2_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_ || _loc3_)
                           {
                              §§push(2);
                              if(!_loc2_)
                              {
                                 addr123:
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = this.hostComponent.getStyle("dynaLibName");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"icon.dynaLibName");
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                           }
                           addr150:
                           §§push(3);
                        }
                        §§push(§§pop().§§slot[1]);
                        if(_loc3_)
                        {
                           §§goto(addr150);
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = this.hostComponent.getStyle("icon");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"icon.dynaBmpSourceName");
                  }
                  §§goto(addr160);
               }
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && _loc3_))
               {
                  §§push(1);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = BlendMode.OVERLAY;
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"blendBar.blendMode");
                     if(_loc3_ || _loc1_)
                     {
                        §§goto(addr109);
                     }
                  }
                  §§goto(addr123);
               }
               §§goto(addr150);
            }
            §§push(§§newactivation());
         }
         addr160:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get advanceBar() : Group
      {
         return this._686650417advanceBar;
      }
      
      public function set advanceBar(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._686650417advanceBar;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._686650417advanceBar = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"advanceBar",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get blendBar() : HGroup
      {
         return this._940952062blendBar;
      }
      
      public function set blendBar(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._940952062blendBar;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._940952062blendBar = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blendBar",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get capBar() : Group
      {
         return this._1367696671capBar;
      }
      
      public function set capBar(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1367696671capBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1367696671capBar = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"capBar",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get capBarMask() : HGroup
      {
         return this._1747238253capBarMask;
      }
      
      public function set capBarMask(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1747238253capBarMask;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1747238253capBarMask = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"capBarMask",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get capBubble() : Button
      {
         return this._1321302782capBubble;
      }
      
      public function set capBubble(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1321302782capBubble;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1321302782capBubble = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"capBubble",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get capBubbleLabel() : LocaLabel
      {
         return this._1494859114capBubbleLabel;
      }
      
      public function set capBubbleLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1494859114capBubbleLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1494859114capBubbleLabel = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"capBubbleLabel",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3226745icon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._3226745icon = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc4_ || Boolean(this))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : Group
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1131509414progressBar = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get stripeBar() : HGroup
      {
         return this._187521914stripeBar;
      }
      
      public function set stripeBar(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._187521914stripeBar;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._187521914stripeBar = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stripeBar",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : EmergencySuccessBarComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:EmergencySuccessBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr51:
      }
   }
}

