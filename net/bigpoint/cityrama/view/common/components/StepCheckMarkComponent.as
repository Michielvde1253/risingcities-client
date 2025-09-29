package net.bigpoint.cityrama.view.common.components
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
   import mx.core.mx_internal;
   import mx.filters.*;
   import mx.styles.*;
   import spark.components.Group;
   
   use namespace mx_internal;
   
   public class StepCheckMarkComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _StepCheckMarkComponent_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var index:int;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function StepCheckMarkComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || _loc1_)
         {
            §§push(null);
            if(!_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  addr108:
                  §§pop().§§slot[3] = this;
                  if(_loc3_)
                  {
                     addr113:
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_)
                        {
                        }
                        addr208:
                        i = 0;
                        addr211:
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
                                    if(!(_loc3_ || _loc1_))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(_loc3_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc3_)
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(_loc4_ && _loc1_)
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
                        addr207:
                     }
                     addr155:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return StepCheckMarkComponent[param1];
                     },bindings,watchers);
                     if(!_loc4_)
                     {
                        addr166:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(!_loc4_)
                        {
                           addr183:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(!_loc4_)
                           {
                              this.mxmlContent = [this._StepCheckMarkComponent_BriskImageDynaLib1_i()];
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        §§goto(addr211);
                     }
                     §§goto(addr207);
                  }
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_components_StepCheckMarkComponentWatcherSetupUtil");
                     if(!_loc4_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr208);
                  }
                  addr138:
                  §§pop().§§slot[5]["init"](null);
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr155);
                  }
                  §§goto(addr208);
               }
               addr64:
               mx_internal::_document = this;
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc2_))
                  {
                     §§pop().§§slot[1] = this._StepCheckMarkComponent_bindingsSetup();
                     if(!(_loc4_ && _loc2_))
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§pop().§§slot[2] = [];
                           if(!(_loc4_ && _loc2_))
                           {
                              addr105:
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr208);
                        }
                        §§goto(addr138);
                     }
                     §§goto(addr183);
                  }
                  §§goto(addr108);
               }
               §§goto(addr113);
            }
            addr36:
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc4_)
                        {
                           super();
                           if(_loc4_)
                           {
                           }
                        }
                        §§goto(addr166);
                     }
                     §§goto(addr208);
                  }
                  §§goto(addr105);
               }
               §§goto(addr64);
            }
            §§goto(addr183);
         }
         §§goto(addr36);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            StepCheckMarkComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr44);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function _StepCheckMarkComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "_StepCheckMarkComponent_BriskImageDynaLib1";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  addr73:
                  BindingManager.executeBindings(this,"_StepCheckMarkComponent_BriskImageDynaLib1",this._StepCheckMarkComponent_BriskImageDynaLib1);
               }
            }
            §§goto(addr79);
         }
         this._StepCheckMarkComponent_BriskImageDynaLib1 = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr73);
         }
         addr79:
         return _loc1_;
      }
      
      private function _StepCheckMarkComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc3_ && _loc3_))
                  {
                     addr89:
                     §§push(0);
                     if(_loc2_ || _loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("iconLib");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"_StepCheckMarkComponent_BriskImageDynaLib1.dynaLibName");
                        if(_loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           addr97:
                           §§push(§§pop().§§slot[1]);
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("iconName");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"_StepCheckMarkComponent_BriskImageDynaLib1.dynaBmpSourceName");
                  }
                  §§goto(addr98);
               }
            }
            §§goto(addr97);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§goto(addr89);
            §§push(1);
         }
         addr98:
         return §§pop();
      }
   }
}

