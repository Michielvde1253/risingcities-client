package net.bigpoint.cityrama.view.common.skins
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
   import mx.events.PropertyChangeEvent;
   import mx.events.StateChangeEvent;
   import mx.filters.*;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class DynamicPlusButtonSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1418157577iconAsset:BriskImageDynaLib;
      
      private var _263713807overlayGroup:HGroup;
      
      private var _1849499341plusIcon:BriskImageDynaLib;
      
      private var _2011710186sparkle:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:DynamicPlusButton;
      
      public function DynamicPlusButtonSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc3_)
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(null);
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr62:
                     §§pop().§§slot[5] = §§pop();
                     if(_loc4_ || _loc1_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc4_ || _loc3_)
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc4_)
                           {
                           }
                           addr362:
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
                                       if(_loc4_ || Boolean(this))
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(_loc4_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc3_ && _loc2_)
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc3_)
                                          {
                                             §§pop().§§slot[4] = §§pop();
                                             if(!(_loc4_ || Boolean(this)))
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
                        this.mx_internal::_bindingsByDestination = {};
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        addr119:
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                           §§pop().§§slot[1] = this._DynamicPlusButtonSkin_bindingsSetup();
                           if(_loc4_)
                           {
                              §§push(§§newactivation());
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§pop().§§slot[2] = [];
                                 if(!_loc3_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc4_)
                                    {
                                       §§pop().§§slot[3] = this;
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          if(_watcherSetupUtil == null)
                                          {
                                             if(!_loc3_)
                                             {
                                                §§push(§§newactivation());
                                                if(_loc3_ && _loc2_)
                                                {
                                                }
                                             }
                                             mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                             addr200:
                                             if(_loc4_)
                                             {
                                                addr224:
                                                mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   this.width = 40;
                                                   if(_loc4_ || Boolean(this))
                                                   {
                                                   }
                                                }
                                                addr308:
                                                states = [new State({
                                                   "name":"up",
                                                   "overrides":[]
                                                }),new State({
                                                   "name":"down",
                                                   "overrides":[]
                                                }),new State({
                                                   "name":"over",
                                                   "overrides":[new SetProperty().initializeFromObject({
                                                      "target":"plusIcon",
                                                      "name":"dynaBmpSourceName",
                                                      "value":"ui_mainbar_icon_add_mouseover"
                                                   })]
                                                }),new State({
                                                   "name":"disabled",
                                                   "overrides":[]
                                                }),new State({
                                                   "name":"inactive",
                                                   "overrides":[]
                                                })];
                                                if(!_loc3_)
                                                {
                                                   addr358:
                                                   §§push(§§newactivation());
                                                }
                                                §§goto(addr362);
                                             }
                                             this.height = 40;
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr362);
                                          }
                                       }
                                    }
                                    addr359:
                                    §§pop().§§slot[4] = 0;
                                    §§goto(addr362);
                                 }
                                 addr296:
                                 this.addEventListener("currentStateChange",this.___DynamicPlusButtonSkin_SparkSkin1_currentStateChange);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§goto(addr308);
                                 }
                                 §§goto(addr358);
                              }
                           }
                           this.cacheAsBitmap = true;
                           if(!(_loc3_ && Boolean(this)))
                           {
                              addr271:
                              this.mxmlContent = [this._DynamicPlusButtonSkin_HGroup1_c(),this._DynamicPlusButtonSkin_HGroup2_i(),this._DynamicPlusButtonSkin_HGroup3_c(),this._DynamicPlusButtonSkin_BriskImageDynaLib8_i(),this._DynamicPlusButtonSkin_BriskImageDynaLib9_i()];
                              if(_loc4_)
                              {
                                 addr286:
                                 this.currentState = "up";
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                              }
                              §§goto(addr296);
                           }
                           §§goto(addr358);
                        }
                        §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_DynamicPlusButtonSkinWatcherSetupUtil");
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                           }
                           §§goto(addr359);
                        }
                        §§goto(addr271);
                     }
                     addr189:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return DynamicPlusButtonSkin[param1];
                     },bindings,watchers);
                     if(_loc4_)
                     {
                        §§goto(addr200);
                     }
                     §§goto(addr362);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!_loc3_)
                  {
                     §§goto(addr189);
                  }
                  §§goto(addr362);
               }
               this.mx_internal::_bindingsBeginWithWord = {};
               if(!_loc3_)
               {
                  addr101:
                  super();
                  if(_loc4_ || _loc2_)
                  {
                     mx_internal::_document = this;
                     if(!_loc3_)
                     {
                        §§goto(addr119);
                     }
                     §§goto(addr286);
                  }
               }
               §§goto(addr224);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc4_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               §§goto(addr359);
            }
            §§goto(addr101);
         }
         §§goto(addr62);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            DynamicPlusButtonSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr53);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr53:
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
      
      private function handleCurrentStateChange() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            TweenMax.to(this.iconAsset,0,{"colorMatrixFilter":{"saturation":1}});
         }
         var _loc1_:§--UNKNOWN--§ = currentState;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§push("up");
            if(!_loc2_)
            {
               if(§§pop() === _loc1_)
               {
                  if(_loc2_ && _loc3_)
                  {
                     addr152:
                     §§push(2);
                     if(_loc3_)
                     {
                        addr155:
                     }
                  }
               }
               else
               {
                  §§push("over");
                  if(_loc3_)
                  {
                     if(§§pop() === _loc1_)
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(1);
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                        else
                        {
                           addr170:
                           §§push(3);
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push("down");
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  if(§§pop() === _loc1_)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr152);
                     }
                  }
                  else
                  {
                     §§push("disabled");
                     if(_loc3_)
                     {
                     }
                     addr175:
                     if(§§pop() !== _loc1_)
                     {
                        §§push(5);
                     }
                  }
                  addr177:
                  §§push(4);
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr185);
            }
            if(§§pop() === _loc1_)
            {
               if(!_loc2_)
               {
                  §§goto(addr170);
               }
               §§goto(addr185);
            }
            else
            {
               §§goto(addr175);
               §§push("inactive");
            }
            §§goto(addr177);
         }
         §§push(0);
         if(_loc2_ && _loc3_)
         {
            §§goto(addr155);
         }
         addr185:
         switch(§§pop())
         {
            case 0:
               TweenMax.to(this.overlayGroup,0,{"tint":16751616});
               if(_loc3_)
               {
                  break;
               }
               addr62:
               break;
            case 1:
               TweenMax.to(this.overlayGroup,0,{"tint":178896});
               if(_loc3_)
               {
                  break;
               }
               §§goto(addr62);
               break;
            case 2:
               TweenMax.to(this.overlayGroup,0,{"tint":16751616});
               if(_loc2_)
               {
                  addr74:
                  break;
               }
               §§goto(addr62);
               break;
            case 3:
            case 4:
               TweenMax.to(this.overlayGroup,0,{"tint":12038312});
               if(!_loc2_)
               {
                  §§goto(addr74);
               }
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(this.hostComponent);
            if(_loc3_)
            {
               §§push(§§pop());
               if(!(_loc4_ && param2))
               {
                  §§goto(addr59);
               }
               §§pop();
               if(_loc3_)
               {
               }
               §§goto(addr67);
            }
            §§goto(addr48);
         }
         addr48:
         §§push(§§pop().inactive);
         if(_loc3_)
         {
            §§goto(addr58);
         }
         addr59:
         if(§§pop())
         {
            if(_loc4_ && Boolean(param1))
            {
            }
            addr58:
            §§push(§§pop());
         }
         if(§§pop())
         {
            if(!(_loc4_ && Boolean(this)))
            {
               addr67:
               param1 = "inactive";
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr80);
         }
         super.setCurrentState(param1,param2);
         addr80:
         this.hostComponent;
      }
      
      private function _DynamicPlusButtonSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
            }
            _loc1_.mxmlContent = [this._DynamicPlusButtonSkin_BriskImageDynaLib1_c(),this._DynamicPlusButtonSkin_BriskImageDynaLib2_c(),this._DynamicPlusButtonSkin_BriskImageDynaLib3_c()];
            §§goto(addr87);
         }
         _loc1_.left = 0;
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr87);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr87:
                     if(_loc3_)
                     {
                        addr105:
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                        §§goto(addr118);
                     }
                     _loc1_.document = this;
                     addr118:
                     return _loc1_;
                  }
               }
               §§goto(addr105);
            }
         }
         §§goto(addr105);
      }
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr37);
         }
         _loc1_.dynaBmpSourceName = "button_40px_left";
         if(_loc3_)
         {
            addr37:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr42:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr42);
      }
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.dynaBmpSourceName = "button_40px_middle";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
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
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "button_40px_right";
               if(_loc2_ && Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _DynamicPlusButtonSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.left = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                     addr72:
                     _loc1_.blendMode = "overlay";
                     if(!(_loc2_ && _loc3_))
                     {
                        addr82:
                        _loc1_.horizontalAlign = "center";
                        if(_loc3_)
                        {
                           _loc1_.mxmlContent = [this._DynamicPlusButtonSkin_BriskImageDynaLib4_c(),this._DynamicPlusButtonSkin_BriskImageDynaLib5_c(),this._DynamicPlusButtonSkin_BriskImageDynaLib6_c()];
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                        §§goto(addr141);
                     }
                     addr130:
                     this.overlayGroup = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr141);
                  }
               }
               §§goto(addr135);
            }
            _loc1_.id = "overlayGroup";
            if(_loc3_ || Boolean(_loc1_))
            {
               addr120:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr130);
            }
            addr135:
            BindingManager.executeBindings(this,"overlayGroup",this.overlayGroup);
            addr141:
            return _loc1_;
         }
         _loc1_.gap = 0;
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               §§goto(addr72);
            }
            §§goto(addr82);
         }
         §§goto(addr120);
      }
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "button_40px_left";
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "button_40px_middle";
            if(!_loc3_)
            {
               addr58:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr63:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr63);
      }
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "button_40px_right";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr66);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _DynamicPlusButtonSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = 0;
               if(_loc3_ || _loc3_)
               {
               }
               _loc1_.mxmlContent = [this._DynamicPlusButtonSkin_BriskImageDynaLib7_i()];
               addr72:
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr104);
               }
               _loc1_.document = this;
               §§goto(addr104);
            }
            addr52:
            _loc1_.right = 0;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr104:
                  return _loc1_;
               }
            }
            §§goto(addr72);
         }
         _loc1_.bottom = 0;
         if(!_loc2_)
         {
            §§goto(addr52);
         }
         §§goto(addr72);
      }
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.id = "iconAsset";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr58:
                     BindingManager.executeBindings(this,"iconAsset",this.iconAsset);
                  }
               }
               this.iconAsset = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr58);
               }
            }
         }
         return _loc1_;
      }
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
               if(_loc3_)
               {
               }
               §§goto(addr67);
            }
            _loc1_.mouseEnabled = false;
            if(_loc3_ || _loc2_)
            {
            }
            addr62:
            _loc1_.horizontalCenter = 10;
            if(_loc3_)
            {
               addr67:
               _loc1_.id = "plusIcon";
               if(!(_loc2_ && Boolean(this)))
               {
                  addr77:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr89:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr110);
                     }
                  }
               }
               this.plusIcon = _loc1_;
               if(_loc3_ || Boolean(this))
               {
                  BindingManager.executeBindings(this,"plusIcon",this.plusIcon);
               }
               addr110:
               return _loc1_;
            }
            §§goto(addr89);
         }
         _loc1_.mouseChildren = false;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalCenter = 10;
            if(!_loc2_)
            {
               §§goto(addr62);
            }
            §§goto(addr89);
         }
         §§goto(addr77);
      }
      
      private function _DynamicPlusButtonSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "sparkle";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(_loc3_)
               {
               }
               addr39:
               _loc1_.top = -7;
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr56:
                  _loc1_.left = -5;
                  if(_loc2_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_)
                     {
                        _loc1_.id = "sparkle";
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr103);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr103);
                  }
               }
            }
            this.sparkle = _loc1_;
            if(_loc2_)
            {
               §§goto(addr103);
            }
            addr103:
            BindingManager.executeBindings(this,"sparkle",this.sparkle);
            return _loc1_;
         }
         _loc1_.visible = false;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr39);
         }
         §§goto(addr56);
      }
      
      public function ___DynamicPlusButtonSkin_SparkSkin1_currentStateChange(param1:StateChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.handleCurrentStateChange();
         }
      }
      
      private function _DynamicPlusButtonSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
               }
               §§goto(addr73);
            }
            §§goto(addr57);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_)
         {
            §§push(0);
            if(_loc2_)
            {
               §§pop()[§§pop()] = new Binding(this,function():String
               {
                  var _loc1_:* = hostComponent.iconLibName;
                  return _loc1_ == undefined ? null : String(_loc1_);
               },null,"iconAsset.dynaLibName");
               if(_loc2_)
               {
                  addr57:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(!_loc3_)
                     {
                        addr64:
                        §§pop()[1] = new Binding(this,function():String
                        {
                           var _loc1_:* = hostComponent.iconImageName;
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"iconAsset.dynaBmpSourceName");
                        addr71:
                        §§push(§§newactivation());
                     }
                  }
                  §§goto(addr73);
               }
               §§goto(addr71);
            }
            §§goto(addr64);
         }
         addr73:
         return §§pop().§§slot[1];
      }
      
      [Bindable(event="propertyChange")]
      public function get iconAsset() : BriskImageDynaLib
      {
         return this._1418157577iconAsset;
      }
      
      public function set iconAsset(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1418157577iconAsset;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1418157577iconAsset = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconAsset",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get overlayGroup() : HGroup
      {
         return this._263713807overlayGroup;
      }
      
      public function set overlayGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._263713807overlayGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"overlayGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._263713807overlayGroup = param1;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get plusIcon() : BriskImageDynaLib
      {
         return this._1849499341plusIcon;
      }
      
      public function set plusIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1849499341plusIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1849499341plusIcon = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusIcon",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get sparkle() : BriskImageDynaLib
      {
         return this._2011710186sparkle;
      }
      
      public function set sparkle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2011710186sparkle;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._2011710186sparkle = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sparkle",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : DynamicPlusButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

