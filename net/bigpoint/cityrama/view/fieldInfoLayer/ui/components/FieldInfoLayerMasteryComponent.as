package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.citysquare.ui.components.SlimProgressBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class FieldInfoLayerMasteryComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _85291001masteryStar0:BriskImageDynaLib;
      
      private var _85291000masteryStar1:BriskImageDynaLib;
      
      private var _85290999masteryStar2:BriskImageDynaLib;
      
      private var _85290998masteryStar3:BriskImageDynaLib;
      
      private var _85290997masteryStar4:BriskImageDynaLib;
      
      private var _1131509414progressBar:SlimProgressBarComponent;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var _2125013837starGroup:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _masteryLevel:int;
      
      private var _masteryProgress:Number;
      
      private var _dataDirty:Boolean;
      
      private var _masteryStars:Vector.<BriskImageDynaLib>;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function FieldInfoLayerMasteryComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(_loc3_ || Boolean(this))
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc4_ && _loc2_))
               {
                  addr136:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_fieldInfoLayer_ui_components_FieldInfoLayerMasteryComponentWatcherSetupUtil");
                  if(!(_loc4_ && _loc1_))
                  {
                     addr243:
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        addr158:
                        §§pop().§§slot[5]["init"](null);
                        if(_loc3_)
                        {
                           addr170:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return FieldInfoLayerMasteryComponent[param1];
                           },bindings,watchers);
                           if(_loc4_ && Boolean(this))
                           {
                           }
                        }
                        addr186:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_ || _loc1_)
                        {
                           addr208:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc4_)
                           {
                           }
                           addr246:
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
                                       if(_loc4_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(!_loc4_)
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(!(_loc4_ && _loc2_))
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc3_ || _loc1_)
                                             {
                                                §§push(§§newactivation());
                                                if(!_loc4_)
                                                {
                                                   §§pop().§§slot[4] = §§pop();
                                                   if(_loc4_)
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
                        addr242:
                        §§push(§§newactivation());
                     }
                     §§pop().§§slot[4] = 0;
                     §§goto(addr246);
                  }
                  this.percentWidth = 100;
                  if(_loc3_)
                  {
                     addr230:
                     this.mxmlContent = [this._FieldInfoLayerMasteryComponent_VGroup1_c()];
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr246);
                  }
                  §§goto(addr242);
               }
               addr133:
               §§push(§§newactivation());
               if(!_loc4_)
               {
                  §§goto(addr136);
               }
               §§goto(addr158);
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc4_ && Boolean(this)))
                        {
                           super();
                           if(_loc4_ && _loc1_)
                           {
                           }
                           §§goto(addr170);
                        }
                        addr107:
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                        }
                        §§goto(addr243);
                     }
                     §§goto(addr230);
                  }
                  mx_internal::_document = this;
                  if(_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[1] = this._FieldInfoLayerMasteryComponent_bindingsSetup();
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr107);
                        }
                        §§goto(addr208);
                     }
                  }
                  §§goto(addr243);
               }
               §§goto(addr158);
            }
            §§goto(addr186);
         }
         §§pop().§§slot[2] = [];
         if(!(_loc4_ && _loc1_))
         {
            §§push(§§newactivation());
            if(!_loc4_)
            {
               §§pop().§§slot[3] = this;
               if(_loc3_)
               {
                  if(_watcherSetupUtil == null)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr158);
                  }
                  §§goto(addr170);
               }
               §§goto(addr208);
            }
            §§goto(addr158);
         }
         §§goto(addr133);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            FieldInfoLayerMasteryComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               return;
            }
         }
         addr40:
         this.__moduleFactoryInitialized = true;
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
      
      public function setData(param1:int, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            §§push(param1 == this._masteryLevel);
            if(_loc4_)
            {
               §§push(!§§pop());
               if(_loc4_ || _loc3_)
               {
                  if(!§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(param2 == this._masteryProgress);
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                        addr76:
                        this._masteryProgress = param2;
                        if(!_loc3_)
                        {
                           addr81:
                           this._dataDirty = true;
                           if(_loc4_ || Boolean(param2))
                           {
                              invalidateProperties();
                           }
                        }
                        §§goto(addr93);
                     }
                  }
               }
               §§push(!§§pop());
            }
            if(§§pop())
            {
               if(_loc4_)
               {
               }
            }
            addr93:
            return;
         }
         this._masteryLevel = param1;
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr76);
         }
         §§goto(addr81);
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:BriskImageDynaLib = null;
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            super.commitProperties();
            if(_loc5_)
            {
               if(this._dataDirty)
               {
                  if(_loc5_)
                  {
                     this._dataDirty = false;
                     if(_loc5_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr68:
                  var _loc3_:int = 0;
                  addr67:
                  for each(_loc2_ in this.masteryStars)
                  {
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        if(_loc1_ < this._masteryLevel)
                        {
                           if(_loc5_ || Boolean(_loc2_))
                           {
                              _loc2_.dynaBmpSourceName = "mastery_star_blue";
                              if(_loc5_ || Boolean(_loc3_))
                              {
                              }
                           }
                        }
                        else
                        {
                           _loc2_.dynaBmpSourceName = "mastery_star_grey";
                           if(!_loc5_)
                           {
                              continue;
                           }
                        }
                     }
                     _loc1_++;
                  }
               }
               return;
            }
         }
         this.progressBar.progress = this._masteryProgress;
         if(_loc5_ || Boolean(this))
         {
            §§push(0);
            if(_loc5_)
            {
               _loc1_ = §§pop();
            }
            §§goto(addr68);
         }
         §§goto(addr67);
      }
      
      private function get masteryStars() : Vector.<BriskImageDynaLib>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this._masteryStars == null)
            {
               if(_loc2_ || Boolean(this))
               {
                  this._masteryStars = new <BriskImageDynaLib>[this.masteryStar0,this.masteryStar1,this.masteryStar2,this.masteryStar3,this.masteryStar4];
               }
            }
         }
         return this._masteryStars;
      }
      
      private function _FieldInfoLayerMasteryComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            addr86:
            _loc1_.document = this;
            §§goto(addr89);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._FieldInfoLayerMasteryComponent_HGroup1_i(),this._FieldInfoLayerMasteryComponent_SlimProgressBarComponent1_i(),this._FieldInfoLayerMasteryComponent_BriskImageDynaLib6_i(),this._FieldInfoLayerMasteryComponent_Group2_c()];
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _FieldInfoLayerMasteryComponent_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._FieldInfoLayerMasteryComponent_BriskImageDynaLib1_i(),this._FieldInfoLayerMasteryComponent_BriskImageDynaLib2_i(),this._FieldInfoLayerMasteryComponent_BriskImageDynaLib3_i(),this._FieldInfoLayerMasteryComponent_BriskImageDynaLib4_i(),this._FieldInfoLayerMasteryComponent_BriskImageDynaLib5_i()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "starGroup";
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr73:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr78:
                  this.starGroup = _loc1_;
                  if(!(_loc3_ && _loc3_))
                  {
                     addr88:
                     BindingManager.executeBindings(this,"starGroup",this.starGroup);
                  }
               }
               return _loc1_;
            }
            §§goto(addr88);
         }
         §§goto(addr78);
      }
      
      private function _FieldInfoLayerMasteryComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "masteryStar0";
               if(!(_loc3_ && Boolean(this)))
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
                  this.masteryStar0 = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"masteryStar0",this.masteryStar0);
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerMasteryComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.id = "masteryStar1";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                     addr79:
                     BindingManager.executeBindings(this,"masteryStar1",this.masteryStar1);
                  }
                  addr69:
                  this.masteryStar1 = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr79);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         §§goto(addr79);
      }
      
      private function _FieldInfoLayerMasteryComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.id = "masteryStar2";
               if(_loc3_)
               {
               }
               addr69:
               BindingManager.executeBindings(this,"masteryStar2",this.masteryStar2);
               §§goto(addr75);
            }
            addr42:
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr59);
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr42);
            }
            §§goto(addr69);
         }
         addr59:
         this.masteryStar2 = _loc1_;
         if(_loc3_ || _loc3_)
         {
         }
         addr75:
         return _loc1_;
      }
      
      private function _FieldInfoLayerMasteryComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.id = "masteryStar3";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr64:
                  this.masteryStar3 = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr80);
               }
               §§goto(addr74);
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr64);
         }
         addr74:
         BindingManager.executeBindings(this,"masteryStar3",this.masteryStar3);
         addr80:
         return _loc1_;
      }
      
      private function _FieldInfoLayerMasteryComponent_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "masteryStar4";
               if(_loc3_ || _loc3_)
               {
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
                  this.masteryStar4 = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"masteryStar4",this.masteryStar4);
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerMasteryComponent_SlimProgressBarComponent1_i() : SlimProgressBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SlimProgressBarComponent = new SlimProgressBarComponent();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.id = "progressBar";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     addr78:
                     BindingManager.executeBindings(this,"progressBar",this.progressBar);
                  }
               }
               this.progressBar = _loc1_;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr78);
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerMasteryComponent_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
            }
            §§goto(addr36);
         }
         _loc1_.dynaBmpSourceName = "infolayer_divider_new";
         if(!_loc3_)
         {
            addr36:
            _loc1_.id = "splitter";
            if(_loc2_)
            {
               addr41:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr74);
               }
               this.splitter = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
            BindingManager.executeBindings(this,"splitter",this.splitter);
            addr74:
            return _loc1_;
         }
         §§goto(addr41);
      }
      
      private function _FieldInfoLayerMasteryComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.height = 1;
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
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerMasteryComponent_bindingsSetup() : Array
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
               if(_loc2_ || Boolean(this))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§pop()[0] = new Binding(this,function():Number
                     {
                        return starGroup.width;
                     },null,"progressBar.width");
                  }
                  §§goto(addr65);
               }
            }
            §§push(§§newactivation());
         }
         addr65:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar0() : BriskImageDynaLib
      {
         return this._85291001masteryStar0;
      }
      
      public function set masteryStar0(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85291001masteryStar0;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar0",_loc2_,param1));
            }
            §§goto(addr77);
         }
         this._85291001masteryStar0 = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr69);
               }
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar1() : BriskImageDynaLib
      {
         return this._85291000masteryStar1;
      }
      
      public function set masteryStar1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85291000masteryStar1;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._85291000masteryStar1 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar1",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar2() : BriskImageDynaLib
      {
         return this._85290999masteryStar2;
      }
      
      public function set masteryStar2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85290999masteryStar2;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._85290999masteryStar2 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar2",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar3() : BriskImageDynaLib
      {
         return this._85290998masteryStar3;
      }
      
      public function set masteryStar3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85290998masteryStar3;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._85290998masteryStar3 = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar3",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar4() : BriskImageDynaLib
      {
         return this._85290997masteryStar4;
      }
      
      public function set masteryStar4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85290997masteryStar4;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this._85290997masteryStar4 = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar4",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : SlimProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:SlimProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1131509414progressBar = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr54);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get splitter() : BriskImageDynaLib
      {
         return this._1926588729splitter;
      }
      
      public function set splitter(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1926588729splitter;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1926588729splitter = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get starGroup() : HGroup
      {
         return this._2125013837starGroup;
      }
      
      public function set starGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2125013837starGroup;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._2125013837starGroup = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"starGroup",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
   }
}

