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
   
   public class PaperPopupBlueSkin extends SparkSkin implements IBindingClient, IStateClient2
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
      
      public function PaperPopupBlueSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§push(null);
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc1_))
                  {
                     §§push(null);
                     if(!_loc3_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(_loc4_)
                        {
                           addr330:
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              §§push(null);
                           }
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
                                       if(_loc3_ && _loc2_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(!_loc3_)
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(!_loc3_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(!_loc3_)
                                             {
                                                §§push(§§newactivation());
                                                if(_loc4_)
                                                {
                                                   §§pop().§§slot[4] = §§pop();
                                                   if(_loc3_ && _loc3_)
                                                   {
                                                      break;
                                                   }
                                                   continue loop0;
                                                }
                                                continue;
                                             }
                                          }
                                          continue loop2;
                                       }
                                       continue loop1;
                                    }
                                    return;
                                 }
                              }
                           }
                        }
                        addr134:
                        if(_watcherSetupUtil == null)
                        {
                           if(_loc4_ || Boolean(this))
                           {
                              addr144:
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_PaperPopupBlueSkinWatcherSetupUtil");
                                 if(_loc4_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc3_ && Boolean(this))
                                    {
                                    }
                                 }
                              }
                              §§goto(addr330);
                           }
                           addr260:
                           this.currentState = "normal";
                           if(_loc4_)
                           {
                              addr265:
                              this.addEventListener("creationComplete",this.___PaperPopupBlueSkin_SparkSkin1_creationComplete);
                              if(_loc4_ || _loc3_)
                              {
                                 addr277:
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
                                 if(_loc4_ || _loc1_)
                                 {
                                 }
                              }
                              §§goto(addr330);
                              §§push(§§newactivation());
                           }
                           §§goto(addr330);
                        }
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return PaperPopupBlueSkin[param1];
                        },bindings,watchers);
                        addr179:
                        if(!_loc3_)
                        {
                           addr197:
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(_loc4_ || _loc1_)
                           {
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr277);
                           }
                           addr241:
                           this.height = 430;
                           if(!_loc3_)
                           {
                              addr246:
                              this.mxmlContent = [this._PaperPopupBlueSkin_Group1_i(),this._PaperPopupBlueSkin_Group2_c()];
                              if(_loc4_ || _loc2_)
                              {
                              }
                              §§goto(addr277);
                           }
                           §§goto(addr260);
                        }
                        this.width = 785;
                        if(!_loc3_)
                        {
                           §§goto(addr241);
                        }
                        §§goto(addr265);
                     }
                  }
                  addr116:
                  §§pop().§§slot[2] = [];
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc4_)
                        {
                        }
                        §§goto(addr134);
                     }
                  }
                  §§goto(addr277);
               }
               addr56:
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ && _loc1_)
                  {
                  }
                  addr76:
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_)
                  {
                     super();
                     if(_loc4_)
                     {
                        mx_internal::_document = this;
                        if(_loc4_)
                        {
                           addr94:
                           §§push(§§newactivation());
                           if(_loc4_ || Boolean(this))
                           {
                              §§pop().§§slot[1] = this._PaperPopupBlueSkin_bindingsSetup();
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§goto(addr116);
                                 }
                              }
                              §§goto(addr265);
                           }
                        }
                        §§goto(addr330);
                     }
                     §§goto(addr144);
                  }
                  §§goto(addr179);
               }
               this.mx_internal::_bindingsByDestination = {};
               if(!_loc3_)
               {
                  §§goto(addr76);
               }
               §§goto(addr197);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_)
            {
               §§goto(addr56);
            }
            §§goto(addr94);
         }
         §§pop().§§slot[5]["init"](null);
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr134);
         }
         §§goto(addr246);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            PaperPopupBlueSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     return;
                  }
               }
               §§goto(addr53);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr53:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function init() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:uint = 0;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            TweenMax.to(this.overlayBar,0.01,{"tint":311002});
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr137:
            invalidateDisplayList();
            §§goto(addr139);
         }
         TweenMax.to(this.iconOverlay,0.01,{"tint":6340310});
         if(_loc3_ || Boolean(_loc1_))
         {
            TweenMax.to(this.titleDisplay,0.01,{"glowFilter":{
               "color":6340310,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":10,
               "quality":3
            }});
            if(_loc3_ || _loc2_)
            {
               if(getStyle("glowColor"))
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr139:
                  return;
               }
               §§goto(addr137);
            }
            _loc1_ = uint(getStyle("glowColor"));
            if(_loc2_)
            {
            }
            §§goto(addr137);
         }
         TweenMax.to(this,1,{"glowFilter":{
            "color":_loc1_,
            "alpha":1,
            "blurX":29,
            "blurY":29,
            "strength":1.8
         }});
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         §§goto(addr137);
      }
      
      private function _PaperPopupBlueSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = 765;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.width = 80;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr66);
            }
            _loc1_.top = 20;
            if(_loc2_)
            {
               _loc1_.bottom = 18;
               if(!_loc3_)
               {
                  _loc1_.id = "sideMenu";
                  if(_loc2_)
                  {
                  }
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     addr83:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
               }
               this.sideMenu = _loc1_;
               if(_loc2_)
               {
               }
               addr99:
               return _loc1_;
            }
            §§goto(addr83);
         }
         BindingManager.executeBindings(this,"sideMenu",this.sideMenu);
         §§goto(addr83);
      }
      
      private function _PaperPopupBlueSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._PaperPopupBlueSkin_Group3_c(),this._PaperPopupBlueSkin_Group5_i()];
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr70);
               }
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr67:
               _loc1_.document = this;
               §§goto(addr70);
            }
         }
         addr70:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 785;
            if(!_loc2_)
            {
               _loc1_.height = 427;
               if(_loc2_ && _loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._PaperPopupBlueSkin_BriskImageDynaLib1_c(),this._PaperPopupBlueSkin_Group4_i(),this._PaperPopupBlueSkin_DynamicImageButton1_i(),this._PaperPopupBlueSkin_DynamicImageButton2_i()];
            §§goto(addr57);
         }
         _loc1_.bottom = 0;
         if(!(_loc2_ && _loc3_))
         {
            addr57:
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr95);
            }
            _loc1_.document = this;
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_bg";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr82);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.left = 25;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.right = 25;
               if(_loc3_ || _loc2_)
               {
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr94:
                     BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
                  }
                  §§goto(addr100);
               }
               §§goto(addr84);
            }
            _loc1_.top = 20;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr84:
            this.contentGroup = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr94);
            }
            §§goto(addr100);
         }
         _loc1_.bottom = 18;
         if(!_loc2_)
         {
            _loc1_.id = "contentGroup";
            if(!_loc2_)
            {
               §§goto(addr67);
            }
            §§goto(addr94);
         }
         addr100:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "back";
            if(!_loc2_)
            {
               _loc1_.top = 15;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.left = 20;
                  if(!_loc2_)
                  {
                     _loc1_.visible = false;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.id = "backButton";
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     addr89:
                     _loc1_.document = this;
                     if(!_loc2_)
                     {
                        addr94:
                        this.backButton = _loc1_;
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr110);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr89);
               }
               §§goto(addr110);
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"backButton",this.backButton);
         addr110:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "close";
            if(!_loc3_)
            {
               _loc1_.top = 15;
               if(_loc2_)
               {
                  _loc1_.right = 20;
                  if(!_loc3_)
                  {
                     _loc1_.id = "closeButton";
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            addr73:
            this.closeButton = _loc1_;
            if(_loc2_ || _loc2_)
            {
               addr83:
               BindingManager.executeBindings(this,"closeButton",this.closeButton);
               §§goto(addr89);
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _PaperPopupBlueSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
               addr47:
               _loc1_.id = "moveArea";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.moveArea = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"moveArea",this.moveArea);
            }
            _loc1_.mxmlContent = [this._PaperPopupBlueSkin_HGroup1_c(),this._PaperPopupBlueSkin_HGroup2_i(),this._PaperPopupBlueSkin_HGroup3_c()];
            if(_loc2_)
            {
               §§goto(addr47);
            }
         }
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._PaperPopupBlueSkin_BriskImageDynaLib2_c(),this._PaperPopupBlueSkin_BriskImageDynaLib3_c(),this._PaperPopupBlueSkin_BriskImageDynaLib4_c(),this._PaperPopupBlueSkin_BriskImageDynaLib5_c(),this._PaperPopupBlueSkin_BriskImageDynaLib6_c()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr73);
         }
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "layer_clip_left";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_tile";
               if(_loc2_ || Boolean(this))
               {
               }
               addr73:
               _loc1_.document = this;
            }
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.minWidth = 150;
               if(_loc3_)
               {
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
         }
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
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
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr62);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_tile";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.minWidth = 150;
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr81);
                  }
               }
            }
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_right";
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
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mouseEnabled = false;
               if(!_loc2_)
               {
                  _loc1_.mouseChildren = false;
                  if(_loc3_)
                  {
                  }
                  addr129:
                  this.overlayBar = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr140);
               }
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.blendMode = "overlay";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.percentWidth = 100;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.mxmlContent = [this._PaperPopupBlueSkin_BriskImageDynaLib7_c(),this._PaperPopupBlueSkin_BriskImageDynaLib8_c(),this._PaperPopupBlueSkin_BriskImageDynaLib9_c(),this._PaperPopupBlueSkin_BriskImageDynaLib10_c(),this._PaperPopupBlueSkin_BriskImageDynaLib11_c()];
                        if(_loc2_)
                        {
                        }
                        addr107:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                           addr140:
                           return _loc1_;
                        }
                        §§goto(addr129);
                     }
                  }
               }
               _loc1_.id = "overlayBar";
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr107);
               }
               §§goto(addr129);
            }
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr129);
            }
         }
         BindingManager.executeBindings(this,"overlayBar",this.overlayBar);
         §§goto(addr129);
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.dynaBmpSourceName = "layer_clip_left";
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr53);
         }
         addr53:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "layer_clip_tile";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.minWidth = 150;
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr68:
               _loc1_.document = this;
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr68);
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_middle";
               if(!(_loc2_ && _loc2_))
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
         }
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "layer_clip_tile";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr82);
               }
            }
         }
         _loc1_.minWidth = 150;
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_clip_right";
               if(_loc2_)
               {
               }
               §§goto(addr61);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.mouseEnabled = false;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.mouseChildren = false;
                  if(!_loc2_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc2_)
                     {
                     }
                     addr67:
                     _loc1_.paddingLeft = 30;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     _loc1_.mxmlContent = [this._PaperPopupBlueSkin_Group6_c(),this._PaperPopupBlueSkin_LocaLabel1_i()];
                     if(_loc3_)
                     {
                        addr103:
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr108:
                  _loc1_.document = this;
               }
               §§goto(addr111);
            }
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.paddingBottom = 6;
               if(!_loc2_)
               {
                  §§goto(addr67);
               }
            }
            §§goto(addr108);
         }
         _loc1_.paddingRight = 30;
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "bottom";
            if(!_loc2_)
            {
               §§goto(addr67);
            }
            addr111:
            return _loc1_;
         }
         §§goto(addr103);
      }
      
      private function _PaperPopupBlueSkin_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._PaperPopupBlueSkin_BriskImageDynaLib12_i(),this._PaperPopupBlueSkin_BriskImageDynaLib13_i()];
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr48);
            }
         }
         _loc1_.document = this;
         addr48:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib12_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "iconNormal";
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
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr78);
         }
         this.iconNormal = _loc1_;
         if(_loc2_ || _loc3_)
         {
            addr78:
            BindingManager.executeBindings(this,"iconNormal",this.iconNormal);
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_BriskImageDynaLib13_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.blendMode = "overlay";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.top = 0;
               if(_loc3_)
               {
               }
               §§goto(addr100);
            }
            _loc1_.left = 0;
            if(!_loc2_)
            {
               _loc1_.id = "iconOverlay";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr94:
               BindingManager.executeBindings(this,"iconOverlay",this.iconOverlay);
               §§goto(addr100);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr100);
            }
            §§goto(addr94);
         }
         this.iconOverlay = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr94);
         }
         addr100:
         return _loc1_;
      }
      
      private function _PaperPopupBlueSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.text = "";
            if(_loc3_ || _loc2_)
            {
               _loc1_.minWidth = 150;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.styleName = "paperTitle";
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.setStyle("verticalAlign","bottom");
                     if(_loc2_)
                     {
                     }
                     addr89:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr111);
                  }
                  addr106:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     §§goto(addr111);
                  }
                  §§goto(addr121);
               }
            }
            _loc1_.setStyle("paddingBottom",4);
            if(_loc3_ || _loc3_)
            {
            }
            addr111:
            this.titleDisplay = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               addr121:
               BindingManager.executeBindings(this,"titleDisplay",this.titleDisplay);
            }
            return _loc1_;
         }
         _loc1_.id = "titleDisplay";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr89);
         }
         §§goto(addr106);
      }
      
      public function ___PaperPopupBlueSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.init();
         }
      }
      
      private function _PaperPopupBlueSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc2_)
                  {
                     §§push(0);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("dynaLibName");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"iconNormal.dynaLibName");
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(§§pop().§§slot[1]);
                              if(!_loc2_)
                              {
                                 §§push(1);
                                 if(_loc2_ && _loc2_)
                                 {
                                 }
                                 addr113:
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = getStyle("dynaLibName");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"iconOverlay.dynaLibName");
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                              }
                              addr110:
                              §§push(2);
                              if(_loc3_)
                              {
                                 §§goto(addr113);
                              }
                              addr146:
                              §§pop()[§§pop()] = new Binding(this,function():String
                              {
                                 var _loc1_:* = getStyle("icon");
                                 return _loc1_ == undefined ? null : String(_loc1_);
                              },null,"iconOverlay.dynaBmpSourceName");
                           }
                           addr155:
                           return §§pop().§§slot[1];
                           addr154:
                        }
                        §§goto(addr154);
                        §§push(§§newactivation());
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("icon");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"iconNormal.dynaBmpSourceName");
                     if(_loc3_ || _loc2_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || _loc1_)
                        {
                        }
                        addr142:
                        §§push(§§pop().§§slot[1]);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr155);
                     }
                  }
                  addr145:
                  §§goto(addr146);
                  §§push(3);
               }
            }
            §§push(§§newactivation());
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr142);
            }
            §§goto(addr155);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr110);
         }
         §§goto(addr145);
      }
      
      [Bindable(event="propertyChange")]
      public function get backButton() : DynamicImageButton
      {
         return this._1906413305backButton;
      }
      
      public function set backButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1906413305backButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1906413305backButton = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backButton",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get closeButton() : DynamicImageButton
      {
         return this._312699062closeButton;
      }
      
      public function set closeButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._312699062closeButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._312699062closeButton = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"closeButton",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._809612678contentGroup;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._809612678contentGroup = param1;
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
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconNormal() : BriskImageDynaLib
      {
         return this._644749632iconNormal;
      }
      
      public function set iconNormal(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._644749632iconNormal;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._644749632iconNormal = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconNormal",_loc2_,param1));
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1731308137iconOverlay;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1731308137iconOverlay = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconOverlay",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get moveArea() : Group
      {
         return this._104976386moveArea;
      }
      
      public function set moveArea(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._104976386moveArea;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._104976386moveArea = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moveArea",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get overlayBar() : HGroup
      {
         return this._1952801373overlayBar;
      }
      
      public function set overlayBar(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1952801373overlayBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"overlayBar",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1952801373overlayBar = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._216916822sideMenu = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sideMenu",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get titleDisplay() : LocaLabel
      {
         return this._1893287094titleDisplay;
      }
      
      public function set titleDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1893287094titleDisplay;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1893287094titleDisplay = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"titleDisplay",_loc2_,param1));
                  }
               }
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._213507019hostComponent = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr68:
      }
   }
}

