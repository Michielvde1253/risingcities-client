package net.bigpoint.cityrama.view.residentSelection.ui.skins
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
   import mx.events.EffectEvent;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import spark.components.DataGrid;
   import spark.components.DataGroup;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.core.NavigationUnit;
   import spark.effects.Animate;
   import spark.effects.animation.MotionPath;
   import spark.effects.animation.SimpleMotionPath;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class ResidentListSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _721040133motionPath:SimpleMotionPath;
      
      private var _599151817scrollAnimation:Animate;
      
      private var _75450170scrollLeftButton:DynamicImageButton;
      
      private var _1993162593scrollRightButton:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:DataGrid;
      
      public function ResidentListSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§push(null);
            if(!_loc4_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc1_))
                  {
                     §§push(null);
                     if(!_loc4_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        addr277:
                        if(_loc3_ || _loc1_)
                        {
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§push(null);
                           }
                        }
                        this.currentState = "normal";
                        if(_loc3_)
                        {
                           addr282:
                           this._ResidentListSkin_Animate1_i();
                           if(_loc4_)
                           {
                           }
                           addr318:
                           i = 0;
                           addr321:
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
                                       if(_loc4_ && _loc2_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(_loc3_)
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(_loc3_ || _loc2_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc4_ && Boolean(this))
                                             {
                                                continue loop2;
                                             }
                                          }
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
                                       continue loop1;
                                    }
                                    return;
                                 }
                              }
                           }
                           addr317:
                        }
                        this.addEventListener("creationComplete",this.___ResidentListSkin_SparkSkin1_creationComplete);
                        if(!(_loc4_ && _loc3_))
                        {
                           addr298:
                           states = [new State({
                              "name":"normal",
                              "overrides":[]
                           }),new State({
                              "name":"disabled",
                              "overrides":[]
                           })];
                           if(_loc3_)
                           {
                           }
                           §§goto(addr321);
                        }
                        §§goto(addr317);
                     }
                  }
                  addr161:
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_residentSelection_ui_skins_ResidentListSkinWatcherSetupUtil");
                  if(!_loc4_)
                  {
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§pop().§§slot[5]["init"](null);
                        addr171:
                        if(_loc3_ || _loc3_)
                        {
                        }
                        addr240:
                        this.minWidth = 222;
                        if(_loc3_ || Boolean(this))
                        {
                           addr250:
                           this.minHeight = 337;
                           if(!(_loc4_ && _loc2_))
                           {
                              this.blendMode = "normal";
                              if(_loc4_)
                              {
                              }
                              §§goto(addr277);
                           }
                           §§goto(addr298);
                        }
                        this.mxmlContent = [this._ResidentListSkin_HGroup1_c()];
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr277);
                        }
                     }
                     §§goto(addr318);
                  }
                  §§goto(addr277);
               }
               addr195:
               _watcherSetupUtil.setup(this,function(param1:String):*
               {
                  return target[param1];
               },function(param1:String):*
               {
                  return ResidentListSkin[param1];
               },bindings,watchers);
               if(!_loc4_)
               {
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!_loc4_)
                  {
                     addr223:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc3_)
                     {
                        §§goto(addr240);
                     }
                     §§goto(addr282);
                  }
                  §§goto(addr250);
               }
               §§goto(addr240);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_ || Boolean(this))
            {
               this.mx_internal::_bindings = [];
               if(_loc3_)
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
                           if(_loc3_)
                           {
                           }
                           addr122:
                           §§push(§§newactivation());
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§pop().§§slot[2] = [];
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr161);
                              }
                           }
                           §§goto(addr282);
                        }
                     }
                     mx_internal::_document = this;
                     if(!_loc4_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc4_ && _loc3_))
                        {
                           §§pop().§§slot[1] = this._ResidentListSkin_bindingsSetup();
                           if(_loc3_ || _loc1_)
                           {
                              §§goto(addr122);
                           }
                        }
                     }
                  }
                  §§goto(addr298);
               }
               §§goto(addr223);
            }
            §§goto(addr240);
         }
         §§pop().§§slot[3] = this;
         if(_loc3_)
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc2_))
                  {
                     §§goto(addr161);
                  }
                  §§goto(addr171);
               }
            }
         }
         §§goto(addr195);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            ResidentListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr44);
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      public function scrollToPosition(param1:uint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Number = Number(this.dataGroup.layout.getHorizontalScrollPositionDelta(param1));
         if(!(_loc4_ && _loc3_))
         {
            §§push(_loc2_ == 0);
            if(!_loc4_)
            {
               §§push(!§§pop());
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               §§goto(addr51);
            }
            if(§§pop())
            {
               if(!_loc4_)
               {
                  addr51:
                  §§pop();
                  if(_loc4_ && _loc3_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            addr70:
            if(§§pop())
            {
               if(_loc3_)
               {
                  this.motionPath.valueBy = _loc2_;
                  if(_loc3_)
                  {
                  }
               }
               addr79:
               this.scrollAnimation.play();
               return;
            }
            §§goto(addr51);
         }
         §§goto(addr70);
         §§push(!this.scrollAnimation.isPlaying);
      }
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.dataGroup.mouseChildren = false;
         }
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.dataGroup.mouseChildren = true;
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
         this.checkScroll();
         addr28:
      }
      
      private function creationComplete() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.scrollAnimation.target = this.dataGroup.layout;
            if(!_loc2_)
            {
               this.scrollToPosition(NavigationUnit.HOME);
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr64);
            }
            §§goto(addr53);
         }
         this.checkScroll();
         if(!_loc2_)
         {
            addr53:
            this.scrollLeftButton.visible = this.scrollLeftButton.enabled = false;
            §§goto(addr64);
         }
         addr64:
      }
      
      private function checkScroll(param1:FlexEvent = null) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:Vector.<int> = this.dataGroup.getItemIndicesInView();
         var _loc3_:Object = this.dataGroup.getElementAt(0);
         var _loc4_:Object = this.dataGroup.getElementAt(this.dataGroup.numElements - 1);
         if(_loc7_)
         {
            if(this.dataGroup.numElements > 3)
            {
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  if(_loc3_)
                  {
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§push(this.scrollLeftButton);
                        if(_loc7_ || Boolean(this))
                        {
                           addr259:
                           §§push(this.scrollLeftButton);
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(!this.dataGroup.scrollRect.containsRect(_loc3_.getBounds(this.dataGroup)));
                              if(_loc7_)
                              {
                                 addr258:
                                 §§push(§§pop());
                                 if(_loc7_)
                                 {
                                    var _loc5_:* = §§pop();
                                    if(_loc7_)
                                    {
                                       §§pop().enabled = §§pop();
                                       if(!_loc6_)
                                       {
                                          addr262:
                                          §§push(_loc5_);
                                          if(!_loc6_)
                                          {
                                             if(!(_loc6_ && Boolean(_loc3_)))
                                             {
                                                §§pop().visible = §§pop();
                                                if(_loc7_ || Boolean(_loc3_))
                                                {
                                                }
                                                addr130:
                                                §§push(this.scrollRightButton);
                                                if(_loc7_)
                                                {
                                                   §§push(this.scrollRightButton);
                                                   if(!_loc6_)
                                                   {
                                                      §§push(!this.dataGroup.scrollRect.containsRect(_loc4_.getBounds(this.dataGroup)));
                                                      if(!(_loc6_ && Boolean(this)))
                                                      {
                                                         addr210:
                                                         §§push(§§pop());
                                                         if(!(_loc6_ && Boolean(_loc2_)))
                                                         {
                                                            _loc5_ = §§pop();
                                                            if(_loc7_ || Boolean(param1))
                                                            {
                                                               §§pop().enabled = §§pop();
                                                               if(_loc7_ || Boolean(this))
                                                               {
                                                                  §§push(_loc5_);
                                                                  if(_loc7_ || Boolean(this))
                                                                  {
                                                                     if(!(_loc6_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§pop().visible = §§pop();
                                                                        if(_loc6_ && Boolean(_loc2_))
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  addr213:
                                                                  §§pop().visible = §§pop();
                                                                  if(_loc7_ || Boolean(_loc3_))
                                                                  {
                                                                  }
                                                               }
                                                               addr212:
                                                               §§goto(addr213);
                                                            }
                                                            addr211:
                                                            §§goto(addr212);
                                                            §§push(_loc5_);
                                                         }
                                                         §§pop().enabled = §§pop();
                                                         §§goto(addr211);
                                                      }
                                                      addr209:
                                                      _loc5_ = §§pop();
                                                      §§goto(addr210);
                                                   }
                                                   addr208:
                                                   §§goto(addr209);
                                                   §§push(§§pop());
                                                }
                                                else
                                                {
                                                   addr205:
                                                   §§push(this.scrollRightButton);
                                                }
                                                §§goto(addr208);
                                                §§push(true);
                                             }
                                          }
                                          §§pop().visible = §§pop();
                                       }
                                       addr261:
                                       §§goto(addr262);
                                    }
                                    else
                                    {
                                       addr256:
                                    }
                                    addr260:
                                    §§goto(addr261);
                                    §§push(_loc5_);
                                 }
                                 _loc5_ = §§pop();
                              }
                              §§goto(addr258);
                              §§push(§§pop());
                           }
                           §§pop().enabled = §§pop();
                           §§goto(addr260);
                        }
                        this.scrollRightButton.visible = _loc5_ = false;
                        addr226:
                        §§push(this.scrollRightButton);
                        §§push(_loc5_);
                        if(_loc7_)
                        {
                           _loc5_ = §§pop();
                           §§push(_loc5_);
                        }
                        §§pop().enabled = §§pop();
                        §§push(_loc5_);
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           §§goto(addr256);
                        }
                        §§goto(addr259);
                     }
                     addr221:
                  }
                  if(_loc4_)
                  {
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        §§goto(addr130);
                     }
                  }
                  else
                  {
                     §§push(this.scrollRightButton);
                  }
                  §§goto(addr205);
               }
               return;
            }
            §§push(this.scrollLeftButton);
            §§goto(addr226);
            §§push(this.scrollLeftButton);
         }
         §§goto(addr221);
      }
      
      private function _ResidentListSkin_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(_loc3_)
         {
            _loc1_.duration = 500;
            if(_loc3_)
            {
            }
            addr83:
            BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
            §§goto(addr89);
         }
         _loc1_.motionPaths = new <MotionPath>[this._ResidentListSkin_SimpleMotionPath1_i()];
         if(!_loc2_)
         {
            _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
            if(_loc3_ || Boolean(this))
            {
               _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
               if(!(_loc2_ && Boolean(this)))
               {
                  this.scrollAnimation = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _ResidentListSkin_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(!_loc3_)
            {
               this.motionPath = _loc1_;
               if(_loc3_)
               {
               }
            }
            BindingManager.executeBindings(this,"motionPath",this.motionPath);
         }
         return _loc1_;
      }
      
      public function __scrollAnimation_effectStart(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.scrollAnimation_effectStart();
         }
      }
      
      public function __scrollAnimation_effectEnd(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.scrollAnimation_effectEnd();
         }
      }
      
      private function _ResidentListSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
            }
            addr42:
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.gap = 0;
               if(_loc2_)
               {
               }
               addr85:
               _loc1_.document = this;
               §§goto(addr88);
            }
            _loc1_.mxmlContent = [this._ResidentListSkin_VGroup1_c(),this._ResidentListSkin_DataGroup1_i(),this._ResidentListSkin_VGroup2_c()];
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr80);
            }
            §§goto(addr85);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            §§goto(addr42);
         }
         addr80:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
         }
         addr88:
         return _loc1_;
      }
      
      private function _ResidentListSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && Boolean(this))
               {
               }
               addr73:
               _loc1_.mxmlContent = [this._ResidentListSkin_DynamicImageButton1_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            return _loc1_;
         }
         _loc1_.width = 41;
         if(!_loc3_)
         {
            _loc1_.paddingTop = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.left = 0;
               if(_loc2_)
               {
                  §§goto(addr73);
               }
            }
         }
         §§goto(addr73);
      }
      
      private function _ResidentListSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "listLeft";
            if(!_loc3_)
            {
               _loc1_.addEventListener("click",this.__scrollLeftButton_click);
               if(_loc2_ || _loc2_)
               {
               }
               addr48:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr58:
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr91);
                  }
               }
               this.scrollLeftButton = _loc1_;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr91);
            }
            BindingManager.executeBindings(this,"scrollLeftButton",this.scrollLeftButton);
            addr91:
            return _loc1_;
         }
         _loc1_.id = "scrollLeftButton";
         if(_loc2_)
         {
            §§goto(addr48);
         }
         §§goto(addr58);
      }
      
      public function __scrollLeftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _ResidentListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr106:
                  this.dataGroup = _loc1_;
                  if(_loc2_)
                  {
                     addr111:
                     BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
                  }
                  §§goto(addr117);
               }
               addr79:
               _loc1_.id = "dataGroup";
               if(_loc3_)
               {
               }
               §§goto(addr117);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr117:
                  return _loc1_;
               }
               §§goto(addr111);
            }
            §§goto(addr106);
         }
         _loc1_.layout = this._ResidentListSkin_HorizontalLayout1_c();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
            if(!_loc3_)
            {
               §§goto(addr79);
            }
         }
         §§goto(addr106);
      }
      
      private function _ResidentListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(!_loc2_)
         {
            _loc1_.useVirtualLayout = true;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.columnWidth = 222;
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr79);
         }
         _loc1_.clipAndEnableScrolling = true;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.requestedMaxColumnCount = 3;
            if(_loc3_)
            {
               _loc1_.requestedMinColumnCount = 1;
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr79);
         }
         addr79:
         _loc1_.gap = 2;
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.checkScroll();
         }
      }
      
      private function _ResidentListSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.width = 41;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr69);
            }
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.paddingTop = 100;
               if(_loc3_)
               {
                  §§goto(addr69);
               }
            }
         }
         _loc1_.document = this;
         addr69:
         _loc1_.mxmlContent = [this._ResidentListSkin_DynamicImageButton2_i()];
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
         }
         return _loc1_;
      }
      
      private function _ResidentListSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.styleName = "listRight";
            if(_loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.addEventListener("click",this.__scrollRightButton_click);
         if(_loc3_)
         {
            _loc1_.id = "scrollRightButton";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr61);
                  }
               }
               §§goto(addr66);
            }
            addr61:
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr66:
               this.scrollRightButton = _loc1_;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr82);
            }
            BindingManager.executeBindings(this,"scrollRightButton",this.scrollRightButton);
            addr82:
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      public function __scrollRightButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.scrollToPosition(NavigationUnit.PAGE_RIGHT);
         }
      }
      
      public function ___ResidentListSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.creationComplete();
         }
      }
      
      private function _ResidentListSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc1_)
               {
               }
               addr75:
               §§push(§§pop().§§slot[1]);
               if(!_loc3_)
               {
                  addr79:
                  §§pop()[1] = new Binding(this,function():String
                  {
                     var _loc1_:* = getStyle("tooltipScrollRight");
                     return _loc1_ == undefined ? null : String(_loc1_);
                  },null,"scrollRightButton.toolTip");
               }
               §§goto(addr88);
            }
            addr87:
            addr88:
            return §§pop();
            §§push(result);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_)
         {
            §§push(0);
            if(!_loc3_)
            {
               §§pop()[§§pop()] = new Binding(this,function():String
               {
                  var _loc1_:* = getStyle("tooltipScrollLeft");
                  return _loc1_ == undefined ? null : String(_loc1_);
               },null,"scrollLeftButton.toolTip");
               if(_loc2_)
               {
                  §§push(§§newactivation());
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr75);
                  }
               }
               §§goto(addr87);
            }
         }
         §§goto(addr79);
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385593099dataGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._385593099dataGroup = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get motionPath() : SimpleMotionPath
      {
         return this._721040133motionPath;
      }
      
      public function set motionPath(param1:SimpleMotionPath) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._721040133motionPath;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._721040133motionPath = param1;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr58);
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollAnimation() : Animate
      {
         return this._599151817scrollAnimation;
      }
      
      public function set scrollAnimation(param1:Animate) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._599151817scrollAnimation;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._599151817scrollAnimation = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeftButton() : DynamicImageButton
      {
         return this._75450170scrollLeftButton;
      }
      
      public function set scrollLeftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._75450170scrollLeftButton;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._75450170scrollLeftButton = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeftButton",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRightButton() : DynamicImageButton
      {
         return this._1993162593scrollRightButton;
      }
      
      public function set scrollRightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1993162593scrollRightButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1993162593scrollRightButton = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRightButton",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : DataGrid
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:DataGrid) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

