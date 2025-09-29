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
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class PaperPopupSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1906413305backButton:DynamicImageButton;
      
      private var _312699062closeButton:DynamicImageButton;
      
      private var _809612678contentGroup:Group;
      
      private var _644749632iconNormal:BriskImageDynaLib;
      
      private var _1731308137iconOverlay:BriskImageDynaLib;
      
      private var _104976386moveArea:Group;
      
      private var _1952801373overlayBar:HGroup;
      
      private var _216916822sideMenu:Group;
      
      private var _1893287094titleDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:PaperPopupWindow;
      
      public function PaperPopupSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || _loc2_)
                  {
                     §§push(null);
                     if(_loc3_ || _loc2_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(_loc3_ || _loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                           }
                           addr130:
                           §§pop().§§slot[2] = [];
                           if(!_loc4_)
                           {
                              §§push(§§newactivation());
                              if(!(_loc4_ && _loc1_))
                              {
                                 addr143:
                                 §§pop().§§slot[3] = this;
                                 if(!_loc4_)
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(_loc3_ || _loc1_)
                                       {
                                       }
                                    }
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return PaperPopupSkin[param1];
                                    },bindings,watchers);
                                    addr193:
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       addr216:
                                       mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       this.width = 785;
                                       if(_loc3_ || _loc3_)
                                       {
                                          this.height = 430;
                                          if(!_loc4_)
                                          {
                                             addr270:
                                             this.mxmlContent = [this._PaperPopupSkin_Group1_i(),this._PaperPopupSkin_Group2_c()];
                                             if(_loc4_ && Boolean(this))
                                             {
                                             }
                                             addr353:
                                             §§push(§§newactivation());
                                          }
                                       }
                                       this.currentState = "normal";
                                       if(_loc4_ && Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                              }
                              addr354:
                              §§pop().§§slot[4] = 0;
                           }
                           addr357:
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
                                    while(true)
                                    {
                                       if(§§pop() < §§pop().§§slot[1].length)
                                       {
                                          Binding(bindings[i]).execute();
                                          if(!_loc3_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc3_)
                                          {
                                             continue loop1;
                                          }
                                          §§push(§§pop().§§slot[4]);
                                          if(!_loc4_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(!(_loc3_ || _loc3_))
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(!(_loc3_ || Boolean(this)))
                                          {
                                             continue;
                                          }
                                          §§pop().§§slot[4] = §§pop();
                                          if(!(_loc4_ && _loc1_))
                                          {
                                             break;
                                          }
                                       }
                                       return;
                                    }
                                    continue loop0;
                                 }
                              }
                           }
                        }
                        addr294:
                        this.addEventListener("initialize",this.___PaperPopupSkin_SparkSkin1_initialize);
                        if(_loc4_ && _loc1_)
                        {
                        }
                        §§goto(addr353);
                     }
                  }
                  §§push(null);
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               }),new State({
                  "name":"inactive",
                  "overrides":[]
               }),new State({
                  "name":"disabledWithControlBar",
                  "overrides":[]
               }),new State({
                  "name":"normalWithControlBar",
                  "overrides":[]
               }),new State({
                  "name":"inactiveWithControlBar",
                  "overrides":[]
               })];
               if(_loc3_)
               {
                  §§goto(addr353);
               }
               §§goto(addr357);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_ || _loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_ || _loc1_)
                        {
                           super();
                           if(!_loc4_)
                           {
                              mx_internal::_document = this;
                              if(!_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    §§pop().§§slot[1] = this._PaperPopupSkin_bindingsSetup();
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§push(§§newactivation());
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          §§goto(addr130);
                                       }
                                    }
                                    §§goto(addr270);
                                 }
                                 §§goto(addr143);
                              }
                              §§goto(addr294);
                           }
                           §§goto(addr143);
                        }
                        §§goto(addr193);
                     }
                     §§goto(addr216);
                  }
                  §§goto(addr270);
               }
               §§goto(addr216);
            }
            addr178:
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§pop().§§slot[5]["init"](null);
               if(!_loc4_)
               {
                  §§goto(addr193);
               }
               §§goto(addr270);
            }
            §§goto(addr354);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_PaperPopupSkinWatcherSetupUtil");
         if(!(_loc4_ && _loc2_))
         {
            §§goto(addr178);
         }
         §§goto(addr216);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            PaperPopupSkin._watcherSetupUtil = param1;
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
                  if(_loc3_)
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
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
      
      private function init() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = 0;
         var _loc1_:* = 16754688;
         if(!_loc4_)
         {
            if(getStyle("titleColor"))
            {
               if(!_loc4_)
               {
                  §§push(uint(getStyle("titleColor")));
                  if(!(_loc4_ && _loc3_))
                  {
                     _loc1_ = §§pop();
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr115:
                  _loc2_ = §§pop();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr146);
               }
               TweenMax.to(this,1,{"glowFilter":{
                  "color":_loc2_,
                  "alpha":1,
                  "blurX":32,
                  "blurY":32,
                  "strength":1.8
               }});
               if(_loc3_)
               {
                  addr144:
                  invalidateDisplayList();
               }
               §§goto(addr146);
            }
            TweenMax.to(this.overlayBar,0.01,{"tint":_loc1_});
            if(_loc3_ || Boolean(_loc2_))
            {
               TweenMax.to(this.iconOverlay,0.01,{"tint":13602319});
               if(_loc3_)
               {
                  TweenMax.to(this.titleDisplay,0.01,{"glowFilter":{
                     "color":15377202,
                     "alpha":1,
                     "blurX":2,
                     "blurY":2,
                     "strength":10,
                     "quality":3
                  }});
                  if(_loc4_)
                  {
                  }
                  §§goto(addr144);
               }
               if(getStyle("glowColor"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr146:
                  return;
               }
               §§goto(addr144);
            }
         }
         §§goto(addr115);
         §§push(uint(getStyle("glowColor")));
      }
      
      private function _PaperPopupSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.left = 765;
            if(_loc2_)
            {
               _loc1_.width = 80;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.top = 20;
                  if(_loc2_)
                  {
                     _loc1_.bottom = 18;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr83);
                  }
               }
               _loc1_.id = "sideMenu";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
         }
         this.sideMenu = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr83);
         }
         addr83:
         BindingManager.executeBindings(this,"sideMenu",this.sideMenu);
         return _loc1_;
      }
      
      private function _PaperPopupSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._PaperPopupSkin_Group3_c(),this._PaperPopupSkin_Group5_i()];
            if(_loc2_ || _loc3_)
            {
               §§goto(addr62);
            }
            addr62:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr72:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _PaperPopupSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 785;
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.height = 427;
         if(!(_loc2_ && _loc3_))
         {
            addr42:
            _loc1_.bottom = 0;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._PaperPopupSkin_BriskImageDynaLib1_c(),this._PaperPopupSkin_Group4_i(),this._PaperPopupSkin_DynamicImageButton1_i(),this._PaperPopupSkin_DynamicImageButton2_i()];
               if(_loc3_)
               {
               }
               §§goto(addr75);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "layer_bg";
               if(_loc3_)
               {
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr86);
            }
            _loc1_.document = this;
            §§goto(addr86);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || _loc3_)
            {
            }
            addr86:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _PaperPopupSkin_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.left = 25;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.right = 25;
               if(!_loc2_)
               {
                  _loc1_.top = 20;
                  if(_loc3_)
                  {
                     _loc1_.bottom = 18;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr89:
                     BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
                     §§goto(addr95);
                  }
                  _loc1_.id = "contentGroup";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr95);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            addr95:
            return _loc1_;
         }
         this.contentGroup = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr89);
      }
      
      private function _PaperPopupSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "back";
            if(_loc3_)
            {
               _loc1_.top = 15;
               if(!_loc2_)
               {
                  _loc1_.left = 20;
                  if(!_loc2_)
                  {
                     _loc1_.visible = false;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.id = "backButton";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr84:
               this.backButton = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr95);
            }
            BindingManager.executeBindings(this,"backButton",this.backButton);
            addr95:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         §§goto(addr84);
      }
      
      private function _PaperPopupSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "close";
            if(_loc2_)
            {
               _loc1_.top = 15;
               if(!_loc3_)
               {
                  _loc1_.right = 20;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.id = "closeButton";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr73);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         BindingManager.executeBindings(this,"closeButton",this.closeButton);
         addr73:
         this.closeButton = _loc1_;
         if(_loc3_ && _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _PaperPopupSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._PaperPopupSkin_HGroup1_c(),this._PaperPopupSkin_HGroup2_i(),this._PaperPopupSkin_HGroup3_c()];
                  if(_loc2_)
                  {
                     _loc1_.id = "moveArea";
                     if(_loc3_)
                     {
                     }
                     addr84:
                     this.moveArea = _loc1_;
                     if(!_loc3_)
                     {
                        BindingManager.executeBindings(this,"moveArea",this.moveArea);
                     }
                  }
                  addr79:
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     §§goto(addr84);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr79);
               }
            }
            §§goto(addr84);
         }
         return _loc1_;
      }
      
      private function _PaperPopupSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ && _loc3_)
               {
               }
               addr89:
               _loc1_.document = this;
            }
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._PaperPopupSkin_BriskImageDynaLib2_c(),this._PaperPopupSkin_BriskImageDynaLib3_c(),this._PaperPopupSkin_BriskImageDynaLib4_c(),this._PaperPopupSkin_BriskImageDynaLib5_c(),this._PaperPopupSkin_BriskImageDynaLib6_c()];
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr89);
               }
            }
         }
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_left";
               if(_loc3_)
               {
               }
               addr47:
               _loc1_.document = this;
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr47);
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_tile";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr54);
            }
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               §§goto(addr54);
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr69:
               _loc1_.document = this;
               §§goto(addr54);
            }
         }
         addr54:
         _loc1_.minWidth = 150;
         if(_loc3_ || _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_middle";
               if(_loc3_)
               {
               }
               addr46:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr46);
               }
            }
         }
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_tile";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr63:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.minWidth = 150;
               if(!_loc3_)
               {
                  §§goto(addr63);
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.dynaBmpSourceName = "layer_clip_right";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.mouseEnabled = false;
               if(_loc3_)
               {
                  _loc1_.mouseChildren = false;
                  if(_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.blendMode = "overlay";
                        if(_loc2_)
                        {
                        }
                        addr110:
                        _loc1_.document = this;
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     addr88:
                     _loc1_.id = "overlayBar";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(this))
                           {
                           }
                           addr125:
                           BindingManager.executeBindings(this,"overlayBar",this.overlayBar);
                        }
                     }
                     §§goto(addr110);
                  }
               }
               §§goto(addr131);
            }
            §§goto(addr120);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._PaperPopupSkin_BriskImageDynaLib7_c(),this._PaperPopupSkin_BriskImageDynaLib8_c(),this._PaperPopupSkin_BriskImageDynaLib9_c(),this._PaperPopupSkin_BriskImageDynaLib10_c(),this._PaperPopupSkin_BriskImageDynaLib11_c()];
            if(_loc3_)
            {
               _loc1_.setStyle("color",15973895);
               if(_loc3_)
               {
                  §§goto(addr88);
               }
            }
            §§goto(addr110);
         }
         addr120:
         this.overlayBar = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr125);
         }
         addr131:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_left";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr49);
               }
            }
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_tile";
               if(_loc2_)
               {
               }
               addr49:
               _loc1_.minWidth = 150;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr67);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            addr67:
            return _loc1_;
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
         }
         §§goto(addr49);
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_middle";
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
            §§goto(addr45);
         }
         _loc1_.document = this;
         addr45:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_tile";
               if(_loc2_ && _loc2_)
               {
               }
               addr79:
               _loc1_.document = this;
               §§goto(addr82);
            }
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.minWidth = 150;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr82:
               return _loc1_;
            }
         }
         §§goto(addr79);
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "layer_clip_right";
               if(_loc2_)
               {
               }
               addr59:
               _loc1_.document = this;
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr59);
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.mouseEnabled = false;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr114);
            }
            _loc1_.mouseChildren = false;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.paddingBottom = 8;
                     if(!_loc2_)
                     {
                        _loc1_.paddingLeft = 30;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr123);
               }
            }
            §§goto(addr114);
         }
         _loc1_.paddingRight = 30;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "bottom";
            if(!_loc2_)
            {
               §§goto(addr114);
            }
         }
         addr114:
         _loc1_.mxmlContent = [this._PaperPopupSkin_Group6_c(),this._PaperPopupSkin_LocaLabel1_i()];
         if(_loc3_)
         {
            addr123:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr136);
         }
         _loc1_.document = this;
         addr136:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._PaperPopupSkin_BriskImageDynaLib12_i(),this._PaperPopupSkin_BriskImageDynaLib13_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib12_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.left = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.bottom = -2;
               if(_loc3_)
               {
                  _loc1_.id = "iconNormal";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc2_)
                        {
                        }
                        §§goto(addr85);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            this.iconNormal = _loc1_;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"iconNormal",this.iconNormal);
         addr85:
         return _loc1_;
      }
      
      private function _PaperPopupSkin_BriskImageDynaLib13_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.blendMode = "overlay";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.left = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.bottom = -2;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.id = "iconOverlay";
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr94);
                  }
                  §§goto(addr89);
               }
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr89);
         }
         addr89:
         this.iconOverlay = _loc1_;
         if(_loc3_)
         {
            addr94:
            BindingManager.executeBindings(this,"iconOverlay",this.iconOverlay);
         }
         return _loc1_;
      }
      
      private function _PaperPopupSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.text = "";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.minWidth = 150;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.styleName = "paperTitle";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.setStyle("verticalAlign","bottom");
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.id = "titleDisplay";
                  if(_loc3_)
                  {
                  }
                  addr100:
                  this.titleDisplay = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr111);
               }
               BindingManager.executeBindings(this,"titleDisplay",this.titleDisplay);
               addr111:
               return _loc1_;
            }
            addr90:
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr90);
            }
         }
         §§goto(addr100);
      }
      
      public function ___PaperPopupSkin_SparkSkin1_initialize(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.init();
         }
      }
      
      private function _PaperPopupSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc2_)
            {
               §§push(§§newactivation());
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(0);
                     if(_loc2_ || _loc1_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("dynaLibName");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"iconNormal.dynaLibName");
                        if(_loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        addr169:
                        return result;
                        addr167:
                     }
                     addr99:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("icon");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"iconNormal.dynaBmpSourceName");
                     if(_loc3_)
                     {
                     }
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        addr151:
                        §§push(§§pop().§§slot[1]);
                        if(_loc2_ || _loc1_)
                        {
                           addr160:
                           §§pop()[3] = new Binding(this,function():String
                           {
                              var _loc1_:* = getStyle("icon");
                              return _loc1_ == undefined ? null : String(_loc1_);
                           },null,"iconOverlay.dynaBmpSourceName");
                           §§goto(addr167);
                        }
                     }
                     §§goto(addr169);
                  }
                  addr91:
                  §§push(1);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr99);
                  }
                  §§goto(addr160);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr91);
               }
               addr119:
               §§push(2);
               if(!(_loc3_ && _loc1_))
               {
                  §§pop()[§§pop()] = new Binding(this,function():String
                  {
                     var _loc1_:* = getStyle("dynaLibName");
                     return _loc1_ == undefined ? null : String(_loc1_);
                  },null,"iconOverlay.dynaLibName");
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr99);
                  }
                  §§goto(addr169);
               }
               §§goto(addr160);
            }
            §§push(§§newactivation());
            if(_loc2_)
            {
            }
            §§goto(addr151);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_ || _loc2_)
         {
            §§goto(addr119);
         }
         §§goto(addr160);
      }
      
      [Bindable(event="propertyChange")]
      public function get backButton() : DynamicImageButton
      {
         return this._1906413305backButton;
      }
      
      public function set backButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1906413305backButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1906413305backButton = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backButton",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get closeButton() : DynamicImageButton
      {
         return this._312699062closeButton;
      }
      
      public function set closeButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._312699062closeButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._312699062closeButton = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"closeButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._809612678contentGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._809612678contentGroup = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconNormal() : BriskImageDynaLib
      {
         return this._644749632iconNormal;
      }
      
      public function set iconNormal(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._644749632iconNormal;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._644749632iconNormal = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconNormal",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get iconOverlay() : BriskImageDynaLib
      {
         return this._1731308137iconOverlay;
      }
      
      public function set iconOverlay(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1731308137iconOverlay;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1731308137iconOverlay = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconOverlay",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get moveArea() : Group
      {
         return this._104976386moveArea;
      }
      
      public function set moveArea(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._104976386moveArea;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._104976386moveArea = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moveArea",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get overlayBar() : HGroup
      {
         return this._1952801373overlayBar;
      }
      
      public function set overlayBar(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1952801373overlayBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"overlayBar",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1952801373overlayBar = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr49);
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get sideMenu() : Group
      {
         return this._216916822sideMenu;
      }
      
      public function set sideMenu(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._216916822sideMenu;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._216916822sideMenu = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sideMenu",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get titleDisplay() : LocaLabel
      {
         return this._1893287094titleDisplay;
      }
      
      public function set titleDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1893287094titleDisplay;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1893287094titleDisplay = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"titleDisplay",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : PaperPopupWindow
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:PaperPopupWindow) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

