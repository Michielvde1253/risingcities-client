package net.bigpoint.cityrama.view.boosterpackstore.ui.skins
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
   import mx.events.EffectEvent;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import spark.components.DataGrid;
   import spark.components.DataGroup;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.core.NavigationUnit;
   import spark.effects.Animate;
   import spark.effects.animation.MotionPath;
   import spark.effects.animation.SimpleMotionPath;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   public class BoosterpackListSkin extends SparkSkin implements IStateClient2
   {
      private var _385593099dataGroup:DataGroup;
      
      private var _721040133motionPath:SimpleMotionPath;
      
      private var _599151817scrollAnimation:Animate;
      
      private var _75450170scrollLeftButton:DynamicImageButton;
      
      private var _1993162593scrollRightButton:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _providerChanged:Boolean;
      
      private var _213507019hostComponent:DataGrid;
      
      public function BoosterpackListSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && _loc1_))
               {
                  this.mxmlContent = [this._BoosterpackListSkin_HGroup1_c()];
                  if(_loc2_)
                  {
                  }
               }
               this.currentState = "normal";
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr107);
            }
         }
         this._BoosterpackListSkin_Animate1_i();
         if(_loc1_ || _loc2_)
         {
            this.addEventListener("creationComplete",this.___BoosterpackListSkin_SparkSkin1_creationComplete);
            if(!(_loc2_ && Boolean(this)))
            {
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
            }
         }
         addr107:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      public function scrollToPosition(param1:uint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Number = Number(this.dataGroup.layout.getHorizontalScrollPositionDelta(param1));
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§push(_loc2_ == 0);
            if(_loc3_)
            {
               §§push(!§§pop());
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr70);
               }
            }
            §§pop();
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               addr70:
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     this.motionPath.valueBy = _loc2_;
                     if(_loc4_ && Boolean(this))
                     {
                     }
                  }
               }
               return;
               §§push(!this.scrollAnimation.isPlaying);
            }
         }
         this.scrollAnimation.play();
         §§goto(addr70);
      }
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.dataGroup.mouseChildren = false;
         }
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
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
         if(!_loc2_)
         {
            this.scrollAnimation.target = this.dataGroup.layout;
            if(_loc3_)
            {
               this.scrollToPosition(NavigationUnit.HOME);
               if(_loc3_)
               {
                  this.checkScroll();
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr61);
            }
         }
         §§push(this.scrollLeftButton);
         if(!_loc2_)
         {
            var _loc1_:Boolean;
            this.scrollLeftButton.enabled = _loc1_ = false;
            §§pop().visible = _loc1_;
            if(!(_loc2_ && _loc1_))
            {
               addr61:
               this.dataGroup.addEventListener("dataProviderChanged",this.onDataChanged);
               if(!(_loc2_ && Boolean(this)))
               {
                  this.scrollLeftButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.buffLayer"),String("rcl.tooltips.buffLayer.buff.previous"));
                  addr74:
                  if(_loc3_ || _loc1_)
                  {
                     this.scrollRightButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.buffLayer"),String("rcl.tooltips.buffLayer.buff.next"));
                  }
               }
               return;
            }
         }
         §§goto(addr74);
      }
      
      private function onDataChanged(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._providerChanged = true;
            if(!_loc2_)
            {
               this.checkScroll();
            }
         }
      }
      
      private function checkScroll(param1:FlexEvent = null) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(_loc7_)
         {
            this.dataGroup.validateNow();
         }
         var _loc2_:Vector.<int> = this.dataGroup.getItemIndicesInView();
         var _loc3_:Object = this.dataGroup.getElementAt(0);
         var _loc4_:Object = this.dataGroup.getElementAt(this.dataGroup.numElements - 1);
         if(_loc7_)
         {
            §§push(this.dataGroup.numElements > 4);
            if(!_loc6_)
            {
               if(§§pop())
               {
                  if(_loc7_ || Boolean(_loc2_))
                  {
                     §§pop();
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§push(this._providerChanged);
                        if(_loc6_ && Boolean(_loc3_))
                        {
                        }
                     }
                  }
                  §§push(!§§pop());
                  if(_loc6_ && Boolean(_loc3_))
                  {
                  }
               }
               if(§§pop())
               {
                  if(!_loc6_)
                  {
                     if(_loc3_)
                     {
                        addr333:
                        if(!_loc6_)
                        {
                           §§push(this.scrollLeftButton);
                           if(!_loc6_)
                           {
                              §§push(this.scrollLeftButton);
                              if(!(_loc6_ && Boolean(_loc2_)))
                              {
                                 §§push(false);
                                 if(_loc7_ || Boolean(param1))
                                 {
                                    §§push(§§pop());
                                    if(!_loc6_)
                                    {
                                       var _loc5_:* = §§pop();
                                       if(!(_loc6_ && Boolean(_loc3_)))
                                       {
                                          §§pop().enabled = §§pop();
                                          if(!_loc6_)
                                          {
                                             §§push(_loc5_);
                                             if(!_loc6_)
                                             {
                                                if(_loc7_ || Boolean(_loc3_))
                                                {
                                                   §§pop().visible = §§pop();
                                                   addr420:
                                                   if(!_loc6_)
                                                   {
                                                      addr193:
                                                      if(_loc4_)
                                                      {
                                                         if(_loc6_)
                                                         {
                                                         }
                                                         addr356:
                                                         §§push(this.scrollLeftButton);
                                                         if(!(_loc6_ && Boolean(_loc2_)))
                                                         {
                                                            §§push(this.scrollLeftButton);
                                                            if(_loc7_)
                                                            {
                                                               addr369:
                                                               §§push(false);
                                                               if(!(_loc6_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc7_ || Boolean(_loc3_))
                                                                  {
                                                                     _loc5_ = §§pop();
                                                                     if(!(_loc6_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§pop().enabled = §§pop();
                                                                        if(_loc7_)
                                                                        {
                                                                           addr396:
                                                                           §§push(_loc5_);
                                                                           if(_loc7_ || Boolean(this))
                                                                           {
                                                                              if(_loc6_ && Boolean(this))
                                                                              {
                                                                              }
                                                                              §§goto(addr593);
                                                                           }
                                                                           addr592:
                                                                           §§pop().visible = §§pop();
                                                                           §§goto(addr593);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        addr529:
                                                                        §§pop().enabled = §§pop();
                                                                        if(!_loc6_)
                                                                        {
                                                                           §§push(_loc5_);
                                                                           if(!_loc6_)
                                                                           {
                                                                              if(_loc6_ && Boolean(_loc3_))
                                                                              {
                                                                              }
                                                                              §§goto(addr593);
                                                                           }
                                                                           §§goto(addr592);
                                                                        }
                                                                     }
                                                                  }
                                                                  addr590:
                                                                  §§push(_loc5_);
                                                               }
                                                               else
                                                               {
                                                                  addr518:
                                                                  §§push(§§pop());
                                                                  if(_loc7_ || Boolean(this))
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            addr589:
                                                            §§pop().enabled = §§pop();
                                                            §§goto(addr590);
                                                         }
                                                         else
                                                         {
                                                            addr438:
                                                            §§push(this.scrollLeftButton);
                                                            if(_loc6_)
                                                            {
                                                            }
                                                            addr570:
                                                            this.scrollRightButton.visible = _loc5_ = false;
                                                            addr577:
                                                            addr571:
                                                            §§push(_loc5_);
                                                            if(!_loc6_)
                                                            {
                                                               addr576:
                                                               _loc5_ = §§pop();
                                                               §§push(_loc5_);
                                                               addr574:
                                                            }
                                                            §§pop().enabled = §§pop();
                                                            addr578:
                                                            §§push(_loc5_);
                                                            if(_loc7_ || Boolean(_loc2_))
                                                            {
                                                               addr587:
                                                               §§push(§§pop());
                                                               addr586:
                                                            }
                                                            §§goto(addr589);
                                                            addr562:
                                                            addr561:
                                                            addr558:
                                                            addr560:
                                                         }
                                                         §§push(this.scrollRightButton);
                                                         if(_loc7_ || Boolean(this))
                                                         {
                                                            §§push(this.scrollRightButton);
                                                            if(_loc7_)
                                                            {
                                                               §§push(false);
                                                               if(_loc7_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc7_ || Boolean(param1))
                                                                  {
                                                                     _loc5_ = §§pop();
                                                                     if(_loc7_ || Boolean(this))
                                                                     {
                                                                        §§pop().visible = §§pop();
                                                                        if(_loc7_)
                                                                        {
                                                                           §§push(_loc5_);
                                                                           if(!(_loc6_ && Boolean(_loc3_)))
                                                                           {
                                                                              if(!(_loc6_ && Boolean(_loc3_)))
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(!_loc6_)
                                                                                 {
                                                                                    _loc5_ = §§pop();
                                                                                    if(!(_loc6_ && Boolean(_loc3_)))
                                                                                    {
                                                                                       §§pop().enabled = §§pop();
                                                                                       if(!_loc6_)
                                                                                       {
                                                                                          §§push(_loc5_);
                                                                                          if(_loc6_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr586);
                                                                                       }
                                                                                       §§goto(addr589);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§goto(addr574);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              §§goto(addr576);
                                                                           }
                                                                        }
                                                                        §§goto(addr577);
                                                                     }
                                                                     §§goto(addr571);
                                                                  }
                                                                  §§goto(addr570);
                                                               }
                                                               §§goto(addr562);
                                                            }
                                                            §§goto(addr561);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr558);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(this.scrollRightButton);
                                                         if(_loc7_)
                                                         {
                                                            addr424:
                                                            §§push(this.scrollRightButton);
                                                            if(!(_loc6_ && Boolean(this)))
                                                            {
                                                               §§push(true);
                                                               if(_loc7_ || Boolean(_loc3_))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc7_ || Boolean(this))
                                                                  {
                                                                     _loc5_ = §§pop();
                                                                     addr427:
                                                                     if(_loc7_)
                                                                     {
                                                                        §§pop().enabled = §§pop();
                                                                        if(!_loc6_)
                                                                        {
                                                                           §§push(_loc5_);
                                                                           if(!(_loc6_ && Boolean(_loc2_)))
                                                                           {
                                                                              addr317:
                                                                              if(_loc7_ || Boolean(param1))
                                                                              {
                                                                                 addr325:
                                                                                 §§pop().visible = §§pop();
                                                                                 if(_loc6_ && Boolean(this))
                                                                                 {
                                                                                    §§goto(addr356);
                                                                                 }
                                                                                 §§goto(addr593);
                                                                              }
                                                                              §§goto(addr430);
                                                                           }
                                                                           §§goto(addr429);
                                                                        }
                                                                        addr428:
                                                                        addr429:
                                                                        addr430:
                                                                        §§pop().visible = §§pop();
                                                                        if(!_loc6_)
                                                                        {
                                                                           addr433:
                                                                        }
                                                                        addr593:
                                                                        return;
                                                                        §§push(_loc5_);
                                                                     }
                                                                     §§pop().enabled = §§pop();
                                                                     §§goto(addr428);
                                                                  }
                                                                  addr426:
                                                                  _loc5_ = §§pop();
                                                                  §§goto(addr427);
                                                               }
                                                               addr425:
                                                               §§goto(addr426);
                                                               §§push(§§pop());
                                                            }
                                                            §§goto(addr425);
                                                            §§push(true);
                                                         }
                                                      }
                                                      addr422:
                                                      §§goto(addr424);
                                                      §§push(this.scrollRightButton);
                                                   }
                                                   §§goto(addr422);
                                                   §§push(this.scrollRightButton);
                                                }
                                                §§pop().visible = §§pop();
                                                if(!(_loc6_ && Boolean(_loc2_)))
                                                {
                                                   §§goto(addr420);
                                                }
                                                §§goto(addr433);
                                             }
                                             else
                                             {
                                                addr182:
                                                if(_loc7_)
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(!(_loc6_ && Boolean(param1)))
                                                   {
                                                      §§goto(addr193);
                                                   }
                                                   §§goto(addr420);
                                                }
                                             }
                                             §§pop().visible = §§pop();
                                             if(_loc7_ || Boolean(_loc2_))
                                             {
                                                §§goto(addr433);
                                             }
                                             §§goto(addr593);
                                          }
                                          else
                                          {
                                             addr179:
                                             §§push(_loc5_);
                                             if(_loc7_)
                                             {
                                                §§goto(addr182);
                                             }
                                          }
                                          §§goto(addr592);
                                       }
                                       if(_loc7_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr518);
                                       }
                                       §§goto(addr587);
                                    }
                                    _loc5_ = §§pop();
                                    if(_loc7_)
                                    {
                                       §§goto(addr529);
                                    }
                                    else
                                    {
                                       §§goto(addr587);
                                    }
                                 }
                                 else
                                 {
                                    addr160:
                                    §§push(§§pop());
                                    if(!_loc6_)
                                    {
                                       _loc5_ = §§pop();
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          §§pop().enabled = §§pop();
                                          if(_loc7_ || Boolean(_loc2_))
                                          {
                                             §§goto(addr179);
                                          }
                                          §§goto(addr396);
                                       }
                                       §§goto(addr589);
                                    }
                                 }
                                 _loc5_ = §§pop();
                                 §§goto(addr589);
                              }
                              addr556:
                              §§goto(addr570);
                              §§push(this.scrollRightButton);
                           }
                        }
                        §§goto(addr593);
                     }
                     else
                     {
                        §§push(this.scrollLeftButton);
                        if(_loc7_ || Boolean(param1))
                        {
                           §§push(this.scrollLeftButton);
                           if(_loc7_)
                           {
                              §§push(true);
                              if(_loc7_ || Boolean(this))
                              {
                                 §§goto(addr160);
                              }
                              §§goto(addr587);
                           }
                           §§goto(addr369);
                        }
                     }
                  }
                  §§push(this.scrollRightButton);
                  if(_loc7_ || Boolean(this))
                  {
                     §§push(this.scrollRightButton);
                     if(_loc7_ || Boolean(this))
                     {
                        §§push(false);
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           §§push(§§pop());
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              _loc5_ = §§pop();
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 §§pop().enabled = §§pop();
                                 if(!_loc6_)
                                 {
                                    §§push(_loc5_);
                                    if(_loc7_ || Boolean(param1))
                                    {
                                       if(!(_loc6_ && Boolean(param1)))
                                       {
                                          §§pop().visible = §§pop();
                                          if(_loc6_ && Boolean(_loc2_))
                                          {
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr325);
                                       }
                                       §§goto(addr333);
                                    }
                                    else
                                    {
                                       §§goto(addr317);
                                    }
                                 }
                                 §§goto(addr428);
                              }
                              §§goto(addr427);
                           }
                           §§goto(addr426);
                        }
                        §§goto(addr425);
                     }
                     §§goto(addr424);
                  }
                  §§goto(addr193);
               }
               else
               {
                  §§push(this._providerChanged);
               }
               addr554:
               §§goto(addr556);
               §§push(this.scrollLeftButton);
            }
            if(§§pop())
            {
               if(_loc7_ || Boolean(this))
               {
               }
               §§goto(addr420);
            }
            else
            {
               §§push(this.scrollLeftButton);
            }
            §§goto(addr554);
         }
         this._providerChanged = false;
         if(_loc7_)
         {
            if(this.dataGroup.numElements > 4)
            {
               if(_loc7_)
               {
                  §§goto(addr356);
               }
               §§goto(addr433);
            }
            else
            {
               §§push(this.scrollLeftButton);
               if(_loc6_)
               {
                  §§goto(addr554);
               }
               §§goto(addr556);
            }
         }
         §§goto(addr420);
      }
      
      private function _BoosterpackListSkin_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(_loc3_)
         {
            _loc1_.duration = 500;
            if(_loc3_ || _loc3_)
            {
               _loc1_.motionPaths = new <MotionPath>[this._BoosterpackListSkin_SimpleMotionPath1_i()];
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr83:
               BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
            }
            _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
            if(!_loc2_)
            {
               _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
               if(_loc3_)
               {
               }
            }
            this.scrollAnimation = _loc1_;
            if(_loc3_)
            {
               §§goto(addr83);
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackListSkin_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_ || _loc2_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(_loc2_ || _loc3_)
            {
               this.motionPath = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr64);
            }
         }
         BindingManager.executeBindings(this,"motionPath",this.motionPath);
         addr64:
         return _loc1_;
      }
      
      public function __scrollAnimation_effectStart(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.scrollAnimation_effectStart();
         }
      }
      
      public function __scrollAnimation_effectEnd(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.scrollAnimation_effectEnd();
         }
      }
      
      private function _BoosterpackListSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
               _loc1_.mxmlContent = [this._BoosterpackListSkin_Group1_c(),this._BoosterpackListSkin_DataGroup1_i(),this._BoosterpackListSkin_Group2_c()];
               addr56:
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr79);
               }
            }
            _loc1_.document = this;
            §§goto(addr79);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
            §§goto(addr56);
         }
         addr79:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackListSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.width = 40;
               if(!_loc3_)
               {
                  _loc1_.left = 0;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.mxmlContent = [this._BoosterpackListSkin_DynamicImageButton1_i()];
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackListSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.styleName = "listLeft";
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.addEventListener("click",this.__scrollLeftButton_click);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     addr69:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr107);
                     }
                     this.scrollLeftButton = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr107);
                  }
                  §§goto(addr101);
               }
               _loc1_.id = "scrollLeftButton";
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr69);
         }
         addr101:
         BindingManager.executeBindings(this,"scrollLeftButton",this.scrollLeftButton);
         addr107:
         return _loc1_;
      }
      
      public function __scrollLeftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _BoosterpackListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr106);
               }
            }
            _loc1_.layout = this._BoosterpackListSkin_HorizontalLayout1_c();
            if(_loc3_)
            {
               _loc1_.id = "dataGroup";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr95:
               this.dataGroup = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr106);
         }
         BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
         addr106:
         return _loc1_;
      }
      
      private function _BoosterpackListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc3_)
         {
            _loc1_.clipAndEnableScrolling = true;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.useVirtualLayout = true;
               if(_loc3_)
               {
                  _loc1_.gap = 8;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.requestedMaxColumnCount = 4;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr77);
                  }
                  §§goto(addr74);
               }
            }
         }
         _loc1_.requestedColumnCount = 4;
         if(_loc3_)
         {
            addr74:
            _loc1_.columnWidth = 120;
            §§goto(addr77);
         }
         addr77:
         return _loc1_;
      }
      
      private function _BoosterpackListSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 40;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr56);
            }
         }
         _loc1_.mxmlContent = [this._BoosterpackListSkin_DynamicImageButton2_i()];
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr56);
         }
         addr56:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackListSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc2_)
               {
               }
               addr96:
               this.scrollRightButton = _loc1_;
               if(!_loc2_)
               {
                  addr101:
                  BindingManager.executeBindings(this,"scrollRightButton",this.scrollRightButton);
               }
               §§goto(addr107);
            }
            addr86:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr91);
               }
               §§goto(addr101);
            }
            §§goto(addr96);
         }
         _loc1_.styleName = "listRight";
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.addEventListener("click",this.__scrollRightButton_click);
            if(!_loc2_)
            {
               _loc1_.id = "scrollRightButton";
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr86);
               }
            }
            §§goto(addr96);
         }
         addr91:
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         addr107:
         return _loc1_;
      }
      
      public function __scrollRightButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_RIGHT);
         }
      }
      
      public function ___BoosterpackListSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.creationComplete();
         }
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
               if(_loc3_ && Boolean(this))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._385593099dataGroup = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get motionPath() : SimpleMotionPath
      {
         return this._721040133motionPath;
      }
      
      public function set motionPath(param1:SimpleMotionPath) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._721040133motionPath;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._721040133motionPath = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollAnimation() : Animate
      {
         return this._599151817scrollAnimation;
      }
      
      public function set scrollAnimation(param1:Animate) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._599151817scrollAnimation;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._599151817scrollAnimation = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
         addr62:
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeftButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._75450170scrollLeftButton = param1;
         if(_loc3_)
         {
            §§goto(addr48);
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1993162593scrollRightButton = param1;
                  if(_loc4_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRightButton",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr42);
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr73:
      }
   }
}

