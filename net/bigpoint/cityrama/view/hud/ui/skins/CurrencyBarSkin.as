package net.bigpoint.cityrama.view.hud.ui.skins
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
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.hud.ui.components.CurrencyBar;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class CurrencyBarSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _563971436plusButton:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:CurrencyBar;
      
      public function CurrencyBarSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_ || Boolean(this))
               {
                  §§push(§§newactivation());
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(null);
                     if(_loc3_)
                     {
                     }
                     addr62:
                     §§pop().§§slot[5] = §§pop();
                     if(!(_loc3_ && _loc2_))
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc4_)
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc4_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              addr154:
                              if(_loc4_ || _loc1_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(!_loc3_)
                                 {
                                    super();
                                    if(_loc4_)
                                    {
                                       addr100:
                                       mx_internal::_document = this;
                                       if(!_loc3_)
                                       {
                                          §§push(§§newactivation());
                                          if(_loc4_ || _loc2_)
                                          {
                                             §§pop().§§slot[1] = this._CurrencyBarSkin_bindingsSetup();
                                             if(!_loc3_)
                                             {
                                                §§push(§§newactivation());
                                                if(_loc4_)
                                                {
                                                   §§pop().§§slot[2] = [];
                                                   if(_loc4_)
                                                   {
                                                   }
                                                }
                                                addr179:
                                                §§pop().§§slot[5]["init"](null);
                                                if(_loc4_)
                                                {
                                                }
                                             }
                                          }
                                          addr285:
                                          §§pop().§§slot[4] = 0;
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
                                                      if(_loc3_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(_loc4_)
                                                      {
                                                         §§push(§§pop().§§slot[4]);
                                                         if(!_loc3_)
                                                         {
                                                            §§push(uint(§§pop() + 1));
                                                            if(_loc3_)
                                                            {
                                                               continue loop2;
                                                            }
                                                         }
                                                         §§push(§§newactivation());
                                                         if(_loc4_)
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
                                       addr207:
                                       mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                       if(_loc4_)
                                       {
                                          mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                    }
                                 }
                                 addr191:
                                 _watcherSetupUtil.setup(this,function(param1:String):*
                                 {
                                    return target[param1];
                                 },function(param1:String):*
                                 {
                                    return CurrencyBarSkin[param1];
                                 },bindings,watchers);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§goto(addr207);
                                 }
                                 addr284:
                                 §§goto(addr285);
                                 §§push(§§newactivation());
                              }
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                              }
                              §§goto(addr285);
                           }
                           §§push(§§newactivation());
                           if(!(_loc3_ && _loc2_))
                           {
                              addr139:
                              §§pop().§§slot[3] = this;
                              if(_loc4_ || _loc1_)
                              {
                                 if(_watcherSetupUtil == null)
                                 {
                                    if(!_loc3_)
                                    {
                                       §§goto(addr154);
                                    }
                                    §§goto(addr284);
                                 }
                              }
                              §§goto(addr191);
                           }
                           §§goto(addr285);
                        }
                        this.mxmlContent = [this._CurrencyBarSkin_Group1_c()];
                        if(_loc4_)
                        {
                        }
                        §§goto(addr285);
                     }
                     this.currentState = "normal";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr285);
                  }
                  addr61:
                  §§goto(addr62);
                  §§push(null);
               }
               this.addEventListener("creationComplete",this.___CurrencyBarSkin_SparkSkin1_creationComplete);
               if(!_loc3_)
               {
                  states = [new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr191);
                  }
               }
               §§goto(addr285);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc4_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr61);
               }
               §§goto(addr139);
            }
            §§goto(addr100);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_hud_ui_skins_CurrencyBarSkinWatcherSetupUtil");
         if(_loc4_ || _loc1_)
         {
            §§push(§§newactivation());
            if(_loc4_)
            {
               §§goto(addr179);
            }
            §§goto(addr285);
         }
         §§goto(addr191);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            CurrencyBarSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.icon);
            if(!(_loc2_ && _loc2_))
            {
               §§push(this.hostComponent);
               if(!(_loc2_ && Boolean(this)))
               {
                  addr66:
                  §§push("libName");
                  if(_loc1_ || _loc1_)
                  {
                     §§pop().dynaLibName = §§pop().getStyle(§§pop()) as String;
                     if(_loc1_)
                     {
                        §§push(this.icon);
                     }
                  }
                  §§pop().dynaBmpSourceName = §§pop().getStyle(§§pop()) as String;
               }
               addr65:
               §§goto(addr66);
               §§push("imageName");
            }
            §§goto(addr65);
            §§push(this.hostComponent);
         }
      }
      
      private function _CurrencyBarSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._CurrencyBarSkin_Group2_c(),this._CurrencyBarSkin_BriskImageDynaLib7_i(),this._CurrencyBarSkin_LocaLabel1_i(),this._CurrencyBarSkin_Group3_c()];
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr85);
               }
               §§goto(addr82);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               addr82:
               _loc1_.document = this;
               §§goto(addr85);
            }
         }
         addr85:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.left = 10;
                  if(_loc3_)
                  {
                     _loc1_.right = 10;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr91);
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr91);
               }
            }
            §§goto(addr88);
         }
         _loc1_.mxmlContent = [this._CurrencyBarSkin_HGroup1_c(),this._CurrencyBarSkin_HGroup2_c()];
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr78);
         }
         addr88:
         _loc1_.document = this;
         addr91:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr75:
                  _loc1_.document = this;
               }
            }
            §§goto(addr78);
         }
         _loc1_.mxmlContent = [this._CurrencyBarSkin_BriskImageDynaLib1_c(),this._CurrencyBarSkin_BriskImageDynaLib2_c(),this._CurrencyBarSkin_BriskImageDynaLib3_c()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr78:
            return _loc1_;
         }
         §§goto(addr75);
      }
      
      private function _CurrencyBarSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbar_left";
               if(_loc3_)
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
      
      private function _CurrencyBarSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbar_middle";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr86);
         }
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbar_right";
               if(_loc3_)
               {
               }
               §§goto(addr50);
            }
            §§goto(addr47);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr47:
               _loc1_.document = this;
               §§goto(addr50);
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.left = 10;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr99:
                  _loc1_.document = this;
                  §§goto(addr102);
               }
            }
            _loc1_.mxmlContent = [this._CurrencyBarSkin_BriskImageDynaLib4_c(),this._CurrencyBarSkin_BriskImageDynaLib5_c(),this._CurrencyBarSkin_BriskImageDynaLib6_c()];
            addr71:
            if(_loc2_)
            {
               §§goto(addr89);
            }
            §§goto(addr99);
         }
         _loc1_.right = 6;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               §§goto(addr71);
            }
            §§goto(addr99);
         }
         addr89:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
            }
         }
         addr102:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_)
            {
            }
            §§goto(addr36);
         }
         _loc1_.dynaBmpSourceName = "mainhud_innerbar_left";
         if(!_loc3_)
         {
            §§goto(addr36);
         }
         addr36:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr47);
         }
         _loc1_.dynaBmpSourceName = "mainhud_innerbar_middle";
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr47);
         }
         addr47:
         _loc1_.percentWidth = 100;
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr82);
            }
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_right";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.left = 0;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "icon";
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                           §§goto(addr90);
                        }
                     }
                  }
               }
               this.icon = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr90);
            }
         }
         BindingManager.executeBindings(this,"icon",this.icon);
         addr90:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = 1;
            if(_loc3_ || _loc2_)
            {
               _loc1_.styleName = "fontABlack";
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
            _loc1_.right = 25;
            if(!_loc2_)
            {
               _loc1_.left = 25;
               if(_loc2_ && Boolean(this))
               {
               }
               addr74:
               _loc1_.setStyle("fontSize",11);
               if(!(_loc2_ && Boolean(this)))
               {
                  addr85:
                  _loc1_.id = "labelDisplay";
                  if(_loc3_)
                  {
                     addr90:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           addr107:
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                           addr122:
                           BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
                        }
                        §§goto(addr128);
                     }
                  }
                  this.labelDisplay = _loc1_;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr122);
                  }
                  addr128:
                  return _loc1_;
               }
            }
            §§goto(addr107);
         }
         _loc1_.setStyle("color",16777215);
         if(_loc3_)
         {
            _loc1_.setStyle("textAlign","center");
            if(_loc2_)
            {
            }
            §§goto(addr90);
         }
         §§goto(addr74);
      }
      
      private function _CurrencyBarSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.minWidth = 25;
            if(!_loc2_)
            {
               _loc1_.minHeight = 25;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr79);
            }
            §§goto(addr47);
         }
         _loc1_.verticalCenter = 0;
         if(_loc3_)
         {
            addr47:
            _loc1_.right = 0;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._CurrencyBarSkin_DynamicImageButton1_i()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            §§goto(addr79);
         }
         addr79:
         return _loc1_;
      }
      
      private function _CurrencyBarSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "plusButton";
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.width = 25;
                     if(!_loc2_)
                     {
                        _loc1_.height = 25;
                        if(_loc2_)
                        {
                        }
                        addr84:
                        _loc1_.document = this;
                        if(!_loc2_)
                        {
                           addr89:
                           this.plusButton = _loc1_;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     _loc1_.id = "plusButton";
                     if(_loc2_ && _loc3_)
                     {
                     }
                     §§goto(addr89);
                  }
                  §§goto(addr100);
               }
            }
            BindingManager.executeBindings(this,"plusButton",this.plusButton);
            addr100:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr84);
            }
         }
         §§goto(addr89);
      }
      
      public function ___CurrencyBarSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleCreationComplete();
         }
      }
      
      private function _CurrencyBarSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§pop()[0] = new Binding(this,function():Array
                     {
                        var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
                        return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                     },null,"labelDisplay.filters");
                  }
                  §§goto(addr66);
               }
            }
            §§push(§§newactivation());
         }
         addr66:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3226745icon;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._3226745icon = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr54);
         }
         addr68:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get plusButton() : DynamicImageButton
      {
         return this._563971436plusButton;
      }
      
      public function set plusButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._563971436plusButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._563971436plusButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusButton",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : CurrencyBar
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:CurrencyBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

