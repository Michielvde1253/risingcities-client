package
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
   import mx.core.LayoutDirection;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.filters.*;
   import mx.managers.ToolTipManager;
   import mx.styles.*;
   import net.bigpoint.cityrama.MainApplication;
   import net.bigpoint.cityrama.view.tooltip.HTMLTooltip;
   
   use namespace mx_internal;
   
   public class Main extends MainApplication implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         _skinParts = {
            "controlBarGroup":false,
            "contentGroup":false
         };
      }
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _Main_StylesInit_done:Boolean = false;
      
      private var _embed__font_ArialBlack_medium_normal_1848406807:Class;
      
      private var _embed__font_Arial_medium_normal_170429799:Class;
      
      private var _embed__font_ArialBold_medium_normal_880151399:Class;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function Main()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || _loc2_)
         {
            §§push(null);
            if(_loc3_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_ || _loc1_)
               {
                  addr188:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_MainWatcherSetupUtil");
                  if(!_loc4_)
                  {
                     addr195:
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        addr198:
                        §§pop().§§slot[5]["init"](null);
                        if(_loc3_ || Boolean(this))
                        {
                           addr215:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return Main[param1];
                           },bindings,watchers);
                           if(_loc4_ && _loc3_)
                           {
                           }
                           addr303:
                           loop0:
                           while(true)
                           {
                              §§push(§§newactivation());
                              loop1:
                              while(true)
                              {
                                 §§push(§§pop().§§slot[4]);
                                 while(true)
                                 {
                                    §§push(§§newactivation());
                                    while(true)
                                    {
                                       if(§§pop() < §§pop().§§slot[1].length)
                                       {
                                          Binding(bindings[i]).execute();
                                          if(_loc4_ && Boolean(this))
                                          {
                                             continue loop0;
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc3_)
                                          {
                                             continue loop1;
                                          }
                                          §§push(§§pop().§§slot[4]);
                                          if(!(_loc3_ || _loc1_))
                                          {
                                             break;
                                          }
                                          §§push(uint(§§pop() + 1));
                                          if(_loc4_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc3_)
                                          {
                                             continue;
                                          }
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc3_ || Boolean(this))
                                          {
                                             continue loop0;
                                          }
                                       }
                                       return;
                                    }
                                 }
                              }
                           }
                        }
                        addr231:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(!(_loc4_ && _loc2_))
                        {
                           addr253:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc4_)
                           {
                           }
                        }
                        addr292:
                        this.addEventListener("applicationComplete",this.___Main_MainApplication1_applicationComplete);
                        if(_loc3_)
                        {
                           addr299:
                           §§push(§§newactivation());
                        }
                        §§goto(addr303);
                     }
                     §§pop().§§slot[4] = 0;
                     §§goto(addr303);
                  }
                  this.minWidth = 300;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.addEventListener("initialize",this.___Main_MainApplication1_initialize);
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr299);
                  }
                  §§goto(addr292);
               }
               addr150:
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
                  §§pop().§§slot[3] = this;
                  if(_loc3_ || _loc1_)
                  {
                     addr168:
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_)
                        {
                           addr180:
                           §§push(§§newactivation());
                           if(!(_loc4_ && _loc1_))
                           {
                              §§goto(addr188);
                           }
                           §§goto(addr198);
                        }
                        §§goto(addr195);
                     }
                     §§goto(addr215);
                  }
                  §§goto(addr253);
               }
               §§goto(addr195);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_ || _loc1_)
            {
               this._embed__font_ArialBlack_medium_normal_1848406807 = Main__embed__font_ArialBlack_medium_normal_1848406807;
               if(!_loc4_)
               {
                  this._embed__font_Arial_medium_normal_170429799 = Main__embed__font_Arial_medium_normal_170429799;
                  if(!_loc4_)
                  {
                     this._embed__font_ArialBold_medium_normal_880151399 = Main__embed__font_ArialBold_medium_normal_880151399;
                     if(_loc3_ || _loc2_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc3_)
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc3_ || _loc2_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr215);
                        }
                        §§goto(addr168);
                     }
                     §§goto(addr231);
                  }
                  §§goto(addr253);
               }
               §§goto(addr299);
            }
            this.mx_internal::_bindingsBeginWithWord = {};
            if(!(_loc4_ && _loc3_))
            {
               super();
               if(_loc3_)
               {
                  mx_internal::_document = this;
                  if(!(_loc4_ && _loc1_))
                  {
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§pop().§§slot[1] = this._Main_bindingsSetup();
                        if(!_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_ && _loc3_)
                           {
                           }
                           §§goto(addr195);
                        }
                     }
                     §§goto(addr188);
                  }
                  §§goto(addr195);
               }
               §§goto(addr253);
            }
            §§goto(addr180);
         }
         §§pop().§§slot[2] = [];
         if(_loc3_ || _loc3_)
         {
            §§goto(addr150);
         }
         §§goto(addr198);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            Main._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super.moduleFactory = param1;
            if(_loc4_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr65);
            }
            this.__moduleFactoryInitialized = true;
            if(_loc4_)
            {
               mx_internal::_Main_StylesInit();
            }
            addr65:
            return;
         }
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
      
      private function onInitialize(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            ToolTipManager.toolTipClass = HTMLTooltip;
         }
      }
      
      private function applicationCompleteHandler(param1:FlexEvent) : void
      {
      }
      
      public function ___Main_MainApplication1_initialize(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.onInitialize(param1);
         }
      }
      
      public function ___Main_MainApplication1_applicationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.applicationCompleteHandler(param1);
         }
      }
      
      private function _Main_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(_loc2_ && Boolean(this))
               {
               }
               addr76:
               return §§pop().§§slot[1];
               addr75:
            }
            addr74:
            §§goto(addr75);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc3_))
         {
            §§pop()[0] = new Binding(this,function():String
            {
               var _loc1_:* = LayoutDirection.LTR;
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"this.layoutDirection");
            §§goto(addr74);
         }
         §§goto(addr76);
      }
      
      mx_internal function _Main_StylesInit() : void
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 82456
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
   }
}

