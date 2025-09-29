package net.bigpoint.cityrama.view.shopBook.ui.components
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
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Group;
   import spark.components.HGroup;
   
   use namespace mx_internal;
   
   public class ShopItemProgress extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1131509414progressBar:HGroup;
      
      private var _1239322293progressBarBlend:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ShopItemProgress()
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
            if(_loc4_ || Boolean(this))
            {
               §§pop().§§slot[3] = §§pop();
               addr231:
               if(_loc4_ || _loc3_)
               {
                  addr97:
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[1] = this._ShopItemProgress_bindingsSetup();
                  if(!(_loc3_ && _loc1_))
                  {
                     addr108:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§pop().§§slot[2] = [];
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     §§pop().§§slot[3] = this;
                     if(_loc4_ || _loc2_)
                     {
                        if(_watcherSetupUtil == null)
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              addr139:
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                              }
                              addr253:
                              §§pop().§§slot[4] = 0;
                              addr256:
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
                                             if(_loc3_)
                                             {
                                                continue loop1;
                                             }
                                             §§push(§§pop().§§slot[4]);
                                             if(!_loc3_)
                                             {
                                                §§push(uint(§§pop() + 1));
                                                if(!_loc4_)
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             §§push(§§newactivation());
                                             if(_loc3_ && _loc3_)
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
                           addr209:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc3_ && _loc1_)
                           {
                           }
                           this.mxmlContent = [this._ShopItemProgress_HGroup1_c(),this._ShopItemProgress_HGroup2_i(),this._ShopItemProgress_HGroup3_i()];
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           §§goto(addr256);
                        }
                     }
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return ShopItemProgress[param1];
                     },bindings,watchers);
                     if(_loc4_ || Boolean(this))
                     {
                        addr192:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr209);
                  }
                  addr252:
                  §§goto(addr253);
                  §§push(§§newactivation());
               }
               this.percentWidth = 100;
               if(!_loc3_)
               {
                  §§goto(addr209);
               }
               §§goto(addr252);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr231);
               }
               this.mx_internal::_bindingsByDestination = {};
               if(!(_loc3_ && Boolean(this)))
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!(_loc3_ && Boolean(this)))
                  {
                     super();
                     if(_loc4_)
                     {
                        mx_internal::_document = this;
                        if(_loc4_)
                        {
                        }
                        §§goto(addr108);
                     }
                  }
                  §§goto(addr139);
               }
               §§goto(addr209);
            }
            §§push(§§newactivation());
            if(!_loc3_)
            {
               §§goto(addr97);
            }
            §§goto(addr139);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_shopBook_ui_components_ShopItemProgressWatcherSetupUtil");
         if(_loc4_ || Boolean(this))
         {
            §§push(§§newactivation());
            if(_loc4_)
            {
               §§pop().§§slot[5]["init"](null);
               if(_loc4_)
               {
                  §§goto(addr108);
               }
               §§goto(addr209);
            }
            §§goto(addr139);
         }
         §§goto(addr192);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || ShopItemProgress)
         {
            ShopItemProgress._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr61);
         }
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
         addr61:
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
      
      public function set progress(param1:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            this.progressBar.percentWidth = param1 * 100;
            if(_loc4_)
            {
               this.progressBarBlend.percentWidth = param1 * 100;
            }
         }
         var _loc2_:uint = 11133203;
         if(!_loc3_)
         {
            TweenMax.to(this.progressBarBlend,0,{"tint":_loc2_});
         }
      }
      
      private function _ShopItemProgress_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.left = 10;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  _loc1_.mxmlContent = [this._ShopItemProgress_BriskImageDynaLib1_c(),this._ShopItemProgress_BriskImageDynaLib2_c(),this._ShopItemProgress_BriskImageDynaLib3_c()];
                  addr81:
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  _loc1_.document = this;
               }
               §§goto(addr117);
            }
            _loc1_.right = 10;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr81);
            }
            §§goto(addr117);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr81);
            }
         }
         addr117:
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_left";
               if(_loc2_ && _loc3_)
               {
               }
               addr59:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr59);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_middle";
               if(_loc2_)
               {
               }
               §§goto(addr72);
            }
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_right";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ShopItemProgress_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.left = 13;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.right = 13;
                     if(!_loc2_)
                     {
                        _loc1_.percentWidth = 50;
                        if(_loc3_)
                        {
                           _loc1_.mxmlContent = [this._ShopItemProgress_BriskImageDynaLib4_c(),this._ShopItemProgress_BriskImageDynaLib5_c(),this._ShopItemProgress_BriskImageDynaLib6_c()];
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                     addr125:
                     BindingManager.executeBindings(this,"progressBar",this.progressBar);
                  }
                  _loc1_.id = "progressBar";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr125);
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr125);
            }
            this.progressBar = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr125);
            }
         }
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_left";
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
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr47);
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_middle";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_right";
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
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _ShopItemProgress_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.left = 13;
                  if(_loc3_)
                  {
                     _loc1_.right = 13;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.percentWidth = 50;
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           _loc1_.mxmlContent = [this._ShopItemProgress_BriskImageDynaLib7_c(),this._ShopItemProgress_BriskImageDynaLib8_c(),this._ShopItemProgress_BriskImageDynaLib9_c()];
                           if(_loc2_)
                           {
                           }
                           §§goto(addr121);
                        }
                     }
                     _loc1_.id = "progressBarBlend";
                     if(_loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr121);
                  }
               }
            }
            §§goto(addr115);
         }
         this.progressBarBlend = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr115:
            BindingManager.executeBindings(this,"progressBarBlend",this.progressBarBlend);
            §§goto(addr121);
         }
         addr121:
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_left";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr58);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_middle";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr72);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _ShopItemProgress_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_right";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _ShopItemProgress_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_ || _loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
               }
               addr53:
               return §§pop().§§slot[1];
               addr52:
            }
            addr51:
            §§goto(addr52);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_)
         {
            §§pop()[0] = new Binding(this,function():String
            {
               var _loc1_:* = BlendMode.OVERLAY;
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"progressBarBlend.blendMode");
            §§goto(addr51);
         }
         §§goto(addr53);
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : HGroup
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:HGroup) : void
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
                  this._1131509414progressBar = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBarBlend() : HGroup
      {
         return this._1239322293progressBarBlend;
      }
      
      public function set progressBarBlend(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1239322293progressBarBlend;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1239322293progressBarBlend = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBarBlend",_loc2_,param1));
            }
         }
         addr77:
      }
   }
}

