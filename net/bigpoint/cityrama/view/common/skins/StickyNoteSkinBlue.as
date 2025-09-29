package net.bigpoint.cityrama.view.common.skins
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.BitmapFill;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import spark.components.Group;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Graphic;
   import spark.primitives.Rect;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class StickyNoteSkinBlue extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _StickyNoteSkinBlue_BitmapFill1:BitmapFill;
      
      public var _StickyNoteSkinBlue_Graphic1:Graphic;
      
      public var _StickyNoteSkinBlue_Rect1:Rect;
      
      private var _1682557459bottomTape:Group;
      
      private var _809612678contentGroup:Group;
      
      private var _3314090lala:BriskMCDynaLib;
      
      private var _1718414793leftTape:Group;
      
      private var _1569129122rightTape:Group;
      
      private var _1139886057topTape:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function StickyNoteSkinBlue()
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
            if(_loc4_ || Boolean(this))
            {
               §§pop().§§slot[1] = §§pop();
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                     if(_loc4_ || _loc3_)
                     {
                     }
                     addr67:
                     §§pop().§§slot[5] = §§pop();
                     if(!(_loc3_ && _loc1_))
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc3_)
                        {
                        }
                        addr181:
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                           addr184:
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_StickyNoteSkinBlueWatcherSetupUtil");
                           if(!_loc3_)
                           {
                              addr191:
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                              }
                              addr303:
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
                                       while(true)
                                       {
                                          if(§§pop() < §§pop().§§slot[1].length)
                                          {
                                             Binding(bindings[i]).execute();
                                             if(!_loc4_)
                                             {
                                                break;
                                             }
                                             §§push(§§newactivation());
                                             if(_loc3_ && _loc2_)
                                             {
                                                continue loop1;
                                             }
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
                                             if(!(_loc4_ || _loc2_))
                                             {
                                                continue;
                                             }
                                             §§pop().§§slot[4] = §§pop();
                                             if(!_loc3_)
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
                           addr273:
                           this.currentState = "normal";
                           if(!_loc3_)
                           {
                              addr278:
                              states = [new State({
                                 "name":"normal",
                                 "overrides":[]
                              }),new State({
                                 "name":"disabled",
                                 "overrides":[]
                              })];
                              if(_loc4_ || _loc3_)
                              {
                                 addr302:
                                 §§goto(addr303);
                                 §§push(§§newactivation());
                              }
                           }
                           §§goto(addr303);
                        }
                     }
                     this.mx_internal::_watchers = [];
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsByDestination = {};
                        if(!_loc3_)
                        {
                           this.mx_internal::_bindingsBeginWithWord = {};
                           if(!(_loc3_ && _loc3_))
                           {
                              super();
                              if(_loc3_ && _loc2_)
                              {
                              }
                              §§goto(addr273);
                           }
                           §§goto(addr278);
                        }
                        §§goto(addr303);
                     }
                     §§goto(addr191);
                  }
                  addr127:
                  §§pop().§§slot[1] = this._StickyNoteSkinBlue_bindingsSetup();
                  if(_loc4_ || _loc3_)
                  {
                     addr138:
                     §§push(§§newactivation());
                     if(_loc4_ || _loc2_)
                     {
                        §§pop().§§slot[2] = [];
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§pop().§§slot[3] = this;
                              if(_loc4_)
                              {
                              }
                              §§goto(addr302);
                           }
                        }
                        if(_watcherSetupUtil == null)
                        {
                           if(_loc4_ || _loc2_)
                           {
                              §§goto(addr181);
                           }
                        }
                        addr206:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return StickyNoteSkinBlue[param1];
                        },bindings,watchers);
                        if(_loc4_)
                        {
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(!_loc3_)
                           {
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc3_ && _loc2_)
                              {
                              }
                              §§goto(addr273);
                           }
                           this.mxmlContent = [this._StickyNoteSkinBlue_Group1_c(),this._StickyNoteSkinBlue_Group3_i(),this._StickyNoteSkinBlue_Group4_i(),this._StickyNoteSkinBlue_Group5_i(),this._StickyNoteSkinBlue_Group6_i(),this._StickyNoteSkinBlue_Group7_i()];
                           if(_loc4_)
                           {
                              §§goto(addr273);
                           }
                           §§goto(addr302);
                        }
                        §§goto(addr278);
                     }
                     §§goto(addr184);
                  }
                  §§goto(addr191);
               }
               mx_internal::_document = this;
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || _loc2_)
                  {
                     §§goto(addr127);
                  }
               }
               §§goto(addr191);
            }
            §§pop().§§slot[3] = §§pop();
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(!(_loc3_ && _loc1_))
               {
                  §§goto(addr67);
                  §§push(null);
               }
            }
            §§goto(addr138);
         }
         §§pop().§§slot[5]["init"](null);
         if(!_loc3_)
         {
            §§goto(addr206);
         }
         §§goto(addr278);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            StickyNoteSkinBlue._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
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
         if(_loc2_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function _StickyNoteSkinBlue_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = null;
         _loc1_ = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.bottom = 5;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.right = 5;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 5;
                  if(_loc2_)
                  {
                     _loc1_.left = 5;
                     if(_loc3_)
                     {
                     }
                  }
                  addr90:
                  _loc1_.document = this;
               }
               addr80:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr90);
                  }
               }
            }
            _loc1_.mxmlContent = [this._StickyNoteSkinBlue_Group2_c(),this._StickyNoteSkinBlue_Graphic1_i()];
            if(!_loc3_)
            {
               §§goto(addr80);
            }
         }
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.filters = [this._StickyNoteSkinBlue_DropShadowFilter1_c()];
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
         }
         _loc1_.mxmlContent = [this._StickyNoteSkinBlue_BriskMCDynaLib1_i()];
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr85);
         }
         _loc1_.document = this;
         addr85:
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(_loc2_)
         {
            _loc1_.angle = 90;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.alpha = 0.7;
               if(!_loc3_)
               {
                  _loc1_.blurX = 7;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.blurY = 4;
               if(_loc2_)
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.strength = 0.9;
         addr61:
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaMCSourceName = "postit_bg_blue";
               if(_loc3_)
               {
               }
               addr51:
               _loc1_.id = "lala";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr73:
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr94);
                     }
                     §§goto(addr88);
                  }
               }
            }
            this.lala = _loc1_;
            if(_loc2_)
            {
               addr88:
               BindingManager.executeBindings(this,"lala",this.lala);
            }
            §§goto(addr94);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               §§goto(addr51);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _StickyNoteSkinBlue_Graphic1_i() : Graphic
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Graphic = new Graphic();
         if(_loc2_ || _loc2_)
         {
            _loc1_.blendMode = "multiply";
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._StickyNoteSkinBlue_Rect1_i()];
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "_StickyNoteSkinBlue_Graphic1";
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr80:
               this._StickyNoteSkinBlue_Graphic1 = _loc1_;
               if(!_loc3_)
               {
                  BindingManager.executeBindings(this,"_StickyNoteSkinBlue_Graphic1",this._StickyNoteSkinBlue_Graphic1);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr80);
            }
         }
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_Rect1_i() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!_loc2_)
         {
            _loc1_.fill = this._StickyNoteSkinBlue_BitmapFill1_i();
            if(!_loc2_)
            {
               _loc1_.initialized(this,"_StickyNoteSkinBlue_Rect1");
               if(!_loc2_)
               {
                  this._StickyNoteSkinBlue_Rect1 = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         BindingManager.executeBindings(this,"_StickyNoteSkinBlue_Rect1",this._StickyNoteSkinBlue_Rect1);
         addr50:
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_BitmapFill1_i() : BitmapFill
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BitmapFill = new BitmapFill();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.alpha = 0.8;
            if(_loc2_)
            {
               _loc1_.fillMode = "repeat";
               if(_loc3_)
               {
               }
               addr63:
               this._StickyNoteSkinBlue_BitmapFill1 = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  addr73:
                  BindingManager.executeBindings(this,"_StickyNoteSkinBlue_BitmapFill1",this._StickyNoteSkinBlue_BitmapFill1);
               }
               §§goto(addr79);
            }
            _loc1_.scaleX = 2;
            if(_loc2_)
            {
            }
            addr79:
            return _loc1_;
         }
         _loc1_.scaleY = 2;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr63);
         }
         §§goto(addr73);
      }
      
      private function _StickyNoteSkinBlue_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.left = 15;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.right = 15;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 28;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.bottom = 20;
                     if(_loc2_)
                     {
                        _loc1_.minWidth = 0;
                        if(_loc2_)
                        {
                        }
                        addr76:
                        _loc1_.id = "contentGroup";
                        if(_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        addr98:
                        this.contentGroup = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     §§goto(addr98);
                  }
               }
               _loc1_.minHeight = 0;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr76);
            }
            §§goto(addr109);
         }
         BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
         addr109:
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.left = 30;
               if(_loc3_)
               {
               }
            }
            §§goto(addr59);
         }
         _loc1_.right = 30;
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._StickyNoteSkinBlue_BriskMCDynaLib2_c()];
               if(!_loc2_)
               {
                  §§goto(addr59);
               }
               addr59:
               _loc1_.id = "topTape";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr81:
                        _loc1_.document = this;
                        if(_loc2_ && _loc3_)
                        {
                        }
                        addr96:
                        BindingManager.executeBindings(this,"topTape",this.topTape);
                     }
                  }
                  this.topTape = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr96);
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr81);
      }
      
      private function _StickyNoteSkinBlue_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            addr63:
            _loc1_.document = this;
            §§goto(addr66);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               addr66:
               return _loc1_;
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
         }
         §§goto(addr63);
      }
      
      private function _StickyNoteSkinBlue_Group5_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.bottom = 0;
            if(!_loc2_)
            {
               _loc1_.left = 30;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.right = 30;
                  if(_loc3_)
                  {
                  }
                  addr64:
                  _loc1_.id = "bottomTape";
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr101);
            }
            this.bottomTape = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr101);
         }
         _loc1_.visible = false;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._StickyNoteSkinBlue_BriskMCDynaLib3_c()];
            if(_loc3_)
            {
               §§goto(addr64);
            }
            §§goto(addr101);
         }
         addr101:
         BindingManager.executeBindings(this,"bottomTape",this.bottomTape);
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_BriskMCDynaLib3_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_bottom";
               if(_loc3_)
               {
               }
               addr74:
               _loc1_.document = this;
            }
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr74);
         }
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_Group6_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = 0;
               if(!_loc2_)
               {
                  _loc1_.visible = false;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.mxmlContent = [this._StickyNoteSkinBlue_BriskMCDynaLib4_c()];
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.id = "leftTape";
                        if(_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(!(_loc2_ && _loc3_))
                              {
                                 _loc1_.document = this;
                                 if(_loc2_ && _loc3_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     §§goto(addr112);
                  }
               }
            }
            this.leftTape = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr112);
         }
         BindingManager.executeBindings(this,"leftTape",this.leftTape);
         addr112:
         return _loc1_;
      }
      
      private function _StickyNoteSkinBlue_BriskMCDynaLib4_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_left";
               if(_loc2_ || Boolean(this))
               {
               }
               addr73:
               _loc1_.document = this;
            }
            §§goto(addr76);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _StickyNoteSkinBlue_Group7_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.right = 0;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr57:
               _loc1_.mxmlContent = [this._StickyNoteSkinBlue_BriskMCDynaLib5_c()];
               if(_loc3_)
               {
               }
               §§goto(addr111);
            }
            _loc1_.id = "rightTape";
            if(_loc3_ || _loc3_)
            {
               addr74:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr111);
               }
               this.rightTape = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr111);
               }
            }
            addr111:
            BindingManager.executeBindings(this,"rightTape",this.rightTape);
            return _loc1_;
         }
         _loc1_.visible = false;
         if(!_loc2_)
         {
            §§goto(addr57);
         }
         §§goto(addr74);
      }
      
      private function _StickyNoteSkinBlue_BriskMCDynaLib5_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_right";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
               }
            }
            addr79:
            _loc1_.document = this;
            §§goto(addr82);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            addr82:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _StickyNoteSkinBlue_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc3_)
                  {
                     addr225:
                     §§push(0);
                     if(!_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return lala.width - 5;
                        },null,"_StickyNoteSkinBlue_Graphic1.width");
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(1);
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§pop()[§§pop()] = new Binding(this,function():Number
                                    {
                                       return lala.height - 5;
                                    },null,"_StickyNoteSkinBlue_Graphic1.height");
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_)
                                       {
                                          §§push(§§pop().§§slot[1]);
                                          if(!(_loc2_ && _loc1_))
                                          {
                                             §§push(2);
                                             if(_loc3_ || _loc1_)
                                             {
                                                §§pop()[§§pop()] = new Binding(this,function():Number
                                                {
                                                   return lala.width - 5;
                                                },null,"_StickyNoteSkinBlue_Rect1.width");
                                                if(!(_loc2_ && _loc3_))
                                                {
                                                   addr196:
                                                   §§push(§§newactivation());
                                                   if(!_loc2_)
                                                   {
                                                      §§push(§§pop().§§slot[1]);
                                                      if(_loc2_)
                                                      {
                                                      }
                                                      addr255:
                                                      §§push(7);
                                                      if(!_loc2_)
                                                      {
                                                         addr258:
                                                         §§pop()[§§pop()] = new Binding(this,function():Object
                                                         {
                                                            return rightTape.getStyle("tapeTop") is Number ? rightTape.getStyle("tapeTop") : 5;
                                                         },null,"rightTape.top");
                                                         if(!(_loc2_ && _loc1_))
                                                         {
                                                            addr279:
                                                            §§push(§§newactivation());
                                                            if(_loc2_ && _loc1_)
                                                            {
                                                            }
                                                            addr299:
                                                            §§push(§§pop().§§slot[1]);
                                                         }
                                                      }
                                                   }
                                                   §§push(§§pop().§§slot[1]);
                                                   if(_loc3_)
                                                   {
                                                      addr199:
                                                      §§push(5);
                                                      if(_loc3_)
                                                      {
                                                         addr202:
                                                         §§pop()[§§pop()] = new Binding(this,function():Object
                                                         {
                                                            return leftTape.getStyle("tapeTop") is Number ? leftTape.getStyle("tapeTop") : 5;
                                                         },null,"leftTape.top");
                                                         if(_loc3_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                                addr188:
                                                §§push(§§newactivation());
                                                if(_loc3_ || _loc2_)
                                                {
                                                   §§goto(addr196);
                                                }
                                             }
                                             addr291:
                                             §§pop()[§§pop()] = new Binding(this,function():Object
                                             {
                                                return rightTape.getStyle("tapeBottom") is Number ? rightTape.getStyle("tapeBottom") : 5;
                                             },null,"rightTape.bottom");
                                          }
                                          §§goto(addr300);
                                       }
                                       §§goto(addr214);
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                       addr214:
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_)
                                       {
                                          §§push(6);
                                          if(_loc3_ || _loc1_)
                                          {
                                          }
                                          §§goto(addr258);
                                       }
                                       §§goto(addr300);
                                    }
                                 }
                                 addr179:
                                 §§pop()[§§pop()] = new Binding(this,function():Object
                                 {
                                    return new Bitmap(new testingkax());
                                 },null,"_StickyNoteSkinBlue_BitmapFill1.source");
                                 if(!_loc2_)
                                 {
                                    §§goto(addr188);
                                 }
                                 addr239:
                                 §§push(§§newactivation());
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr299);
                              }
                              §§push(3);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Number
                                 {
                                    return lala.height - 5;
                                 },null,"_StickyNoteSkinBlue_Rect1.height");
                                 if(_loc2_ && _loc1_)
                                 {
                                 }
                                 §§goto(addr239);
                              }
                              §§goto(addr202);
                           }
                        }
                        §§goto(addr299);
                        §§push(§§newactivation());
                     }
                     §§pop()[§§pop()] = new Binding(this,function():Object
                     {
                        return leftTape.getStyle("tapeBottom") is Number ? leftTape.getStyle("tapeBottom") : 5;
                     },null,"leftTape.bottom");
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr239);
                     }
                     §§goto(addr279);
                  }
                  addr290:
                  §§goto(addr291);
                  §§push(8);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc3_)
               {
                  §§goto(addr290);
               }
               addr300:
               return §§pop();
            }
            §§push(§§newactivation());
            if(!_loc2_)
            {
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(4);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr179);
                  }
                  §§goto(addr225);
               }
               §§goto(addr199);
            }
            §§goto(addr279);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr255);
         }
         §§goto(addr290);
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomTape() : Group
      {
         return this._1682557459bottomTape;
      }
      
      public function set bottomTape(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1682557459bottomTape;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1682557459bottomTape = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomTape",_loc2_,param1));
                  }
               }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._809612678contentGroup = param1;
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get lala() : BriskMCDynaLib
      {
         return this._3314090lala;
      }
      
      public function set lala(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3314090lala;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._3314090lala = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lala",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get leftTape() : Group
      {
         return this._1718414793leftTape;
      }
      
      public function set leftTape(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1718414793leftTape;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1718414793leftTape = param1;
                  if(!_loc4_)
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leftTape",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get rightTape() : Group
      {
         return this._1569129122rightTape;
      }
      
      public function set rightTape(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1569129122rightTape;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr50);
         }
         this._1569129122rightTape = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rightTape",_loc2_,param1));
               }
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get topTape() : Group
      {
         return this._1139886057topTape;
      }
      
      public function set topTape(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1139886057topTape;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1139886057topTape = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topTape",_loc2_,param1));
            }
         }
         addr72:
      }
   }
}

