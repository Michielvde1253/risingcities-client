package net.bigpoint.cityrama.view.common.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.model.common.vo.StepMarkerVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.supportClasses.SkinnableComponent;
   import spark.filters.GlowFilter;
   
   public class StepMarkerBarComponent extends SkinnableComponent
   {
      public static const MARKER_CLICKED:String = "MARKER_CLICKED";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         MARKER_CLICKED = "MARKER_CLICKED";
         if(_loc2_ && _loc1_)
         {
         }
         §§goto(addr39);
      }
      
      private static var _skinParts:Object = {
         "markerHGroup":true,
         "progressBar":true
      };
      
      addr39:
      
      private var _data:StepMarkerVo;
      
      private var _dataIsDirty:Boolean;
      
      public var markerHGroup:HGroup;
      
      public var progressBar:Group;
      
      public var addMouseListener:Boolean = true;
      
      private var _clickedMarkerIndex:int;
      
      public function StepMarkerBarComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function set data(param1:StepMarkerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
               }
               addr40:
               invalidateProperties();
            }
            §§goto(addr42);
         }
         this._data = param1;
         if(!_loc3_)
         {
            this._dataIsDirty = true;
            if(_loc3_)
            {
            }
            addr42:
            return;
         }
         §§goto(addr40);
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:Group = null;
         var _loc2_:* = 0;
         var _loc3_:* = NaN;
         var _loc4_:* = null;
         var _loc5_:StepCheckMarkComponent = null;
         if(_loc6_ || Boolean(this))
         {
            super.commitProperties();
            if(_loc6_)
            {
               if(this._dataIsDirty)
               {
                  if(_loc7_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr552);
            }
            addr50:
            _loc1_ = new Group();
            if(_loc6_)
            {
               _loc1_.percentWidth = 100;
               if(_loc6_)
               {
                  §§push(this._data);
                  if(!_loc7_)
                  {
                     if(§§pop().stepActiveStyles.length == 0)
                     {
                        if(!(_loc7_ && Boolean(_loc2_)))
                        {
                           throw new Error("step style list cannot be empty");
                        }
                     }
                     §§goto(addr139);
                  }
                  addr153:
                  if(§§pop().stepInactiveStyles.length != this._data.progressSteps.length)
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        §§goto(addr167);
                     }
                  }
               }
               addr171:
               loop0:
               do
               {
                  if(this.markerHGroup.numElements)
                  {
                     continue;
                  }
                  if(_loc6_)
                  {
                     §§push(0);
                     if(_loc6_ || Boolean(this))
                     {
                        _loc2_ = §§pop();
                        if(_loc6_ || Boolean(_loc2_))
                        {
                           while(true)
                           {
                              §§push(_loc2_);
                              while(true)
                              {
                                 §§push(this._data);
                                 §§goto(addr435);
                              }
                           }
                           addr432:
                        }
                        while(true)
                        {
                           _loc1_ = new Group();
                           if(!_loc7_)
                           {
                              _loc1_.percentWidth = 100;
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 this.markerHGroup.addElement(_loc1_);
                              }
                           }
                           _loc5_ = new StepCheckMarkComponent();
                           _loc5_.styleName = _loc4_;
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              _loc5_.index = _loc2_;
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 if(this.addMouseListener)
                                 {
                                    if(_loc7_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                                 addr370:
                                 this.markerHGroup.addElement(_loc5_);
                                 addr374:
                                 _loc1_ = new Group();
                                 if(!_loc7_)
                                 {
                                    _loc1_.percentWidth = 100;
                                    if(_loc6_ || Boolean(_loc2_))
                                    {
                                       §§push(_loc2_ < this._data.stepInactiveStyles.length - 1);
                                       if(_loc6_ || Boolean(_loc1_))
                                       {
                                          addr422:
                                          if(!§§pop())
                                          {
                                             if(_loc7_)
                                             {
                                             }
                                             addr421:
                                             §§push(§§pop());
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc7_)
                                             {
                                                this.markerHGroup.addElement(_loc1_);
                                                if(_loc7_)
                                                {
                                                }
                                             }
                                          }
                                          _loc2_++;
                                       }
                                       §§pop();
                                       if(_loc7_)
                                       {
                                       }
                                    }
                                    §§push(this._data.hasLastInterval);
                                    if(!(_loc7_ && Boolean(this)))
                                    {
                                       §§goto(addr421);
                                    }
                                    §§goto(addr422);
                                 }
                                 §§goto(addr432);
                              }
                              _loc5_.addEventListener(MouseEvent.ROLL_OVER,this.handleStepMarkerOver);
                              if(_loc6_)
                              {
                              }
                              §§goto(addr374);
                           }
                           _loc5_.addEventListener(MouseEvent.CLICK,this.handleStepMarkerClick);
                           if(_loc6_)
                           {
                           }
                           §§goto(addr370);
                        }
                     }
                     while(true)
                     {
                        §§push(this._data);
                        if(_loc6_)
                        {
                           §§push(§§pop() >= §§pop().progressSteps[_loc2_]);
                           if(!(_loc7_ && Boolean(this)))
                           {
                              if(!§§pop())
                              {
                                 §§push(this._data);
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                 }
                                 addr480:
                                 §§push(§§pop().hasLastInterval);
                                 break;
                              }
                              if(_loc6_ || Boolean(_loc1_))
                              {
                              }
                              §§goto(addr459);
                              while(true)
                              {
                                 §§push(§§pop().stepInactiveStyles[_loc2_]);
                                 if(_loc6_ || Boolean(this))
                                 {
                                    §§goto(addr291);
                                 }
                                 §§goto(addr292);
                              }
                              addr280:
                           }
                           break;
                        }
                        addr435:
                        §§goto(addr546);
                     }
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           §§goto(addr484);
                        }
                        addr546:
                        loop3:
                        while(true)
                        {
                           if(§§pop() >= §§pop().stepInactiveStyles.length)
                           {
                              if(_loc6_ || Boolean(_loc1_))
                              {
                                 this.markerHGroup.addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleBarUpdateComplete);
                                 §§goto(addr509);
                              }
                              addr484:
                              §§push(this.calculateNormalBarProgress());
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop());
                                 if(_loc6_ || Boolean(_loc1_))
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc6_ || Boolean(_loc2_))
                                    {
                                       addr509:
                                       if(_loc6_ || Boolean(_loc2_))
                                       {
                                          addr459:
                                          §§push(0.00001);
                                          if(!(_loc7_ && Boolean(this)))
                                          {
                                             §§push(§§pop());
                                             if(_loc6_)
                                             {
                                                _loc3_ = §§pop();
                                                if(_loc6_ || Boolean(_loc1_))
                                                {
                                                   break loop0;
                                                }
                                             }
                                          }
                                          §§push(§§pop());
                                       }
                                       this.progressBar.percentWidth = _loc3_;
                                       if(_loc6_ || Boolean(_loc2_))
                                       {
                                          break;
                                       }
                                       §§goto(addr552);
                                    }
                                    break;
                                 }
                                 §§goto(addr552);
                              }
                           }
                           else
                           {
                              §§push(this._data);
                              if(_loc6_ || Boolean(this))
                              {
                                 §§push(§§pop().currentProgress);
                                 if(_loc7_ && Boolean(this))
                                 {
                                    continue loop2;
                                 }
                              }
                              while(true)
                              {
                                 §§push(§§pop().stepActiveStyles[_loc2_]);
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    while(true)
                                    {
                                       §§push(§§pop());
                                    }
                                    addr291:
                                 }
                                 addr292:
                                 while(true)
                                 {
                                    _loc4_ = §§pop();
                                    if(!(_loc6_ || Boolean(_loc2_)))
                                    {
                                       break loop3;
                                    }
                                 }
                              }
                              addr252:
                           }
                           addr520:
                           _loc3_ = §§pop();
                           if(!(_loc7_ && Boolean(_loc1_)))
                           {
                              §§goto(addr509);
                           }
                           §§goto(addr552);
                        }
                        this.progressBar.visible = _loc3_ > 0.00001;
                        addr552:
                        return;
                     }
                     §§push(this.calculateAdjustedBarProgress());
                     if(_loc6_ || Boolean(this))
                     {
                        §§goto(addr459);
                     }
                     §§goto(addr520);
                  }
                  while(true)
                  {
                     §§push(this._data);
                     if(!_loc7_)
                     {
                        §§goto(addr252);
                     }
                     §§goto(addr280);
                  }
               }
               while(this.markerHGroup.removeElementAt(0), _loc6_ || Boolean(this));
               
               §§goto(addr480);
               §§push(this._data);
            }
            §§push(this._data);
            if(!_loc7_)
            {
               if(§§pop().stepActiveStyles.length != this._data.stepInactiveStyles.length)
               {
                  if(!_loc7_)
                  {
                     throw new Error("step style list lengths need to match");
                  }
               }
               else
               {
                  §§push(this._data);
                  if(_loc6_)
                  {
                     if(§§pop().hasLastInterval)
                     {
                        if(_loc6_)
                        {
                           §§push(this._data);
                           if(_loc6_ || Boolean(_loc3_))
                           {
                           }
                        }
                        §§goto(addr171);
                     }
                     else
                     {
                        §§push(this._data);
                     }
                     §§goto(addr153);
                  }
               }
               addr150:
               §§goto(addr171);
            }
            if(§§pop().stepInactiveStyles.length + 1 != this._data.progressSteps.length)
            {
               if(!_loc7_)
               {
                  addr139:
                  throw new Error("progressSteps Vector length needs to be styles lenght+1 when component has last interval");
               }
               addr167:
               throw new Error("progressSteps Vector length needs to match styles lenght when component has no last interval");
            }
            §§goto(addr150);
         }
         this._dataIsDirty = false;
         §§goto(addr50);
      }
      
      private function handleBarUpdateComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:StepCheckMarkComponent = null;
         if(!_loc3_)
         {
            this.markerHGroup.removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleBarUpdateComplete);
            if(!(_loc3_ && Boolean(this)))
            {
               if(this.markerHGroup.getElementAt(this.markerHGroup.numElements - 1) is StepCheckMarkComponent)
               {
               }
               §§goto(addr93);
            }
         }
         _loc2_ = this.markerHGroup.getElementAt(this.markerHGroup.numElements - 1) as StepCheckMarkComponent;
         if(!_loc3_)
         {
            if(_loc2_.width != 0)
            {
               if(_loc3_)
               {
               }
            }
            else
            {
               _loc2_.addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleLastElementComplete);
            }
            §§goto(addr93);
         }
         this.positionMarkerHGroup(_loc2_);
         if(_loc3_ && Boolean(param1))
         {
         }
         addr93:
      }
      
      private function handleLastElementComplete(param1:FlexEvent = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(param1.target is StepCheckMarkComponent)
            {
               if(!_loc3_)
               {
                  (param1.target as StepCheckMarkComponent).removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleLastElementComplete);
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.positionMarkerHGroup(param1.target as StepCheckMarkComponent);
         addr63:
      }
      
      private function positionMarkerHGroup(param1:StepCheckMarkComponent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.markerHGroup.right = -param1.width / 2;
         }
      }
      
      private function handleStepMarkerClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(param1.currentTarget is StepCheckMarkComponent)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._clickedMarkerIndex = (param1.currentTarget as StepCheckMarkComponent).index;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr66);
         }
         dispatchEvent(new Event(MARKER_CLICKED));
         addr66:
      }
      
      private function handleStepMarkerOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.target.addEventListener(MouseEvent.ROLL_OUT,this.handleStepMarkerOut);
            if(_loc3_)
            {
            }
            §§goto(addr53);
         }
         param1.target.removeEventListener(MouseEvent.ROLL_OVER,this.handleStepMarkerOver);
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr53);
         }
         addr53:
         param1.target.filters = [new GlowFilter(11596060,1,4,4,100,1)];
      }
      
      private function handleStepMarkerOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.target.addEventListener(MouseEvent.ROLL_OVER,this.handleStepMarkerOver);
            if(!_loc3_)
            {
               param1.target.removeEventListener(MouseEvent.ROLL_OUT,this.handleStepMarkerOut);
               if(_loc3_)
               {
               }
            }
            §§goto(addr44);
         }
         param1.target.filters = [];
         addr44:
      }
      
      private function getProgressInInterval(param1:int, param2:int, param3:int) : Number
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param2)))
         {
            §§push(param2);
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(param1);
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(§§pop() - §§pop());
                  if(_loc4_)
                  {
                     §§push(§§pop());
                     if(!(_loc5_ && Boolean(param3)))
                     {
                        param2 = §§pop();
                        if(_loc5_ && Boolean(this))
                        {
                        }
                        addr90:
                        return param3 / param2;
                        addr89:
                     }
                     addr72:
                     §§push(param1);
                     if(_loc5_)
                     {
                     }
                     §§goto(addr89);
                  }
                  addr78:
                  §§push(§§pop());
                  if(_loc5_ && Boolean(param2))
                  {
                  }
                  §§goto(addr89);
               }
               §§push(§§pop() - §§pop());
               if(!_loc5_)
               {
                  §§goto(addr78);
               }
               §§goto(addr90);
            }
            addr86:
            param3 = §§pop();
            §§goto(addr90);
         }
         §§push(param3);
         if(_loc4_)
         {
            §§goto(addr72);
         }
         §§goto(addr86);
      }
      
      private function calculateNormalBarProgress() : Number
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc2_:* = NaN;
         var _loc3_:* = 0;
         var _loc4_:* = NaN;
         var _loc5_:int = 0;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:* = NaN;
         var _loc11_:* = NaN;
         var _loc12_:* = 0;
         var _loc13_:* = 0;
         §§push(0.00001);
         if(!(_loc14_ && Boolean(_loc2_)))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(_loc15_ || Boolean(_loc3_))
         {
            §§push(this._data);
            if(_loc15_ || Boolean(_loc2_))
            {
               if(§§pop().progressSteps.length)
               {
                  if(_loc15_ || _loc1_)
                  {
                     §§push(this._data);
                     if(_loc15_)
                     {
                        §§push(§§pop().currentProgress);
                        if(!_loc14_)
                        {
                           if(§§pop() > 0)
                           {
                              addr151:
                              addr149:
                              addr150:
                              if(!_loc14_)
                              {
                                 §§push(this._data);
                              }
                              _loc5_ = 0;
                              loop0:
                              while(true)
                              {
                                 §§push(_loc5_);
                                 if(_loc15_)
                                 {
                                    while(true)
                                    {
                                       §§push(this._data);
                                       if(!_loc14_)
                                       {
                                          if(§§pop() >= §§pop().progressSteps.length)
                                          {
                                             if(_loc15_ || Boolean(_loc3_))
                                             {
                                                addr292:
                                                §§push(_loc2_);
                                                if(_loc15_)
                                                {
                                                   §§push(§§pop());
                                                   if(_loc15_ || Boolean(_loc2_))
                                                   {
                                                      _loc6_ = §§pop();
                                                      if(!_loc14_)
                                                      {
                                                         §§push(_loc2_);
                                                         if(!_loc14_)
                                                         {
                                                            §§push(§§pop());
                                                            if(!_loc14_)
                                                            {
                                                               _loc7_ = §§pop();
                                                               §§goto(addr352);
                                                            }
                                                         }
                                                         addr388:
                                                         _loc9_ = §§pop();
                                                         if(!_loc14_)
                                                         {
                                                            §§push(_loc8_);
                                                            if(!(_loc14_ && Boolean(this)))
                                                            {
                                                               §§goto(addr399);
                                                            }
                                                            §§goto(addr438);
                                                         }
                                                         §§goto(addr446);
                                                      }
                                                      addr482:
                                                      §§push(_loc8_);
                                                      if(_loc15_)
                                                      {
                                                         addr485:
                                                         §§push(§§pop());
                                                         if(!_loc14_)
                                                         {
                                                            addr488:
                                                         }
                                                         §§goto(addr505);
                                                      }
                                                   }
                                                   addr555:
                                                   §§push(§§pop());
                                                   if(!(_loc14_ && Boolean(_loc3_)))
                                                   {
                                                      _loc1_ = §§pop();
                                                      if(!(_loc14_ && Boolean(this)))
                                                      {
                                                         addr571:
                                                      }
                                                   }
                                                   §§goto(addr446);
                                                }
                                                §§push(§§pop());
                                                if(!(_loc14_ && Boolean(_loc3_)))
                                                {
                                                   addr385:
                                                   §§push(§§pop());
                                                   if(_loc15_)
                                                   {
                                                      §§goto(addr388);
                                                   }
                                                   §§goto(addr540);
                                                }
                                                §§goto(addr555);
                                             }
                                          }
                                          else
                                          {
                                             §§push(this._data);
                                             if(!_loc14_)
                                             {
                                                if(§§pop().progressSteps[_loc5_] <= this._data.currentProgress)
                                                {
                                                   if(_loc14_)
                                                   {
                                                      continue loop0;
                                                   }
                                                   _loc3_++;
                                                   if(_loc15_ || Boolean(_loc2_))
                                                   {
                                                      _loc5_++;
                                                      if(!(_loc14_ && Boolean(_loc2_)))
                                                      {
                                                         continue loop0;
                                                      }
                                                      §§goto(addr482);
                                                   }
                                                   §§goto(addr571);
                                                }
                                                else
                                                {
                                                   §§push(_loc3_);
                                                   if(_loc15_)
                                                   {
                                                      §§push(0);
                                                      if(!_loc14_)
                                                      {
                                                         §§push(§§pop() == §§pop());
                                                         if(!_loc14_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc15_)
                                                               {
                                                                  §§push(0);
                                                                  if(!(_loc14_ && _loc1_))
                                                                  {
                                                                     addr207:
                                                                     §§push(§§pop());
                                                                     if(_loc14_ && Boolean(_loc3_))
                                                                     {
                                                                     }
                                                                     _loc13_ = §§pop();
                                                                     if(_loc15_ || Boolean(_loc3_))
                                                                     {
                                                                        addr239:
                                                                        §§push(this.getProgressInInterval(_loc12_,_loc13_,this._data.currentProgress));
                                                                        if(!_loc14_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(!(_loc14_ && Boolean(_loc2_)))
                                                                           {
                                                                              _loc4_ = §§pop();
                                                                              if(!_loc14_)
                                                                              {
                                                                                 §§goto(addr292);
                                                                              }
                                                                              §§goto(addr482);
                                                                           }
                                                                           §§goto(addr485);
                                                                        }
                                                                     }
                                                                  }
                                                                  break loop0;
                                                               }
                                                               §§goto(addr335);
                                                            }
                                                            else
                                                            {
                                                               §§push(this._data);
                                                               if(_loc15_)
                                                               {
                                                                  §§push(int(§§pop().progressSteps[_loc3_ - 1]));
                                                                  if(!_loc14_)
                                                                  {
                                                                     §§goto(addr207);
                                                                  }
                                                                  addr377:
                                                                  §§push(§§pop());
                                                                  if(_loc15_ || Boolean(_loc3_))
                                                                  {
                                                                     §§goto(addr385);
                                                                  }
                                                                  §§goto(addr399);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr458);
                                                      }
                                                      §§goto(addr455);
                                                   }
                                                   _loc12_ = §§pop();
                                                   if(_loc15_)
                                                   {
                                                      §§push(this._data);
                                                   }
                                                   §§goto(addr239);
                                                }
                                             }
                                             §§push(int(§§pop().progressSteps[_loc3_]));
                                             if(_loc14_ && Boolean(this))
                                             {
                                                continue;
                                             }
                                             §§goto(addr207);
                                          }
                                       }
                                       break;
                                    }
                                    §§goto(addr458);
                                    §§push(§§pop() < §§pop().progressSteps.length - 1);
                                 }
                                 break;
                              }
                              §§push(0);
                              if(_loc15_)
                              {
                                 §§push(§§pop() > §§pop());
                                 if(!(_loc14_ && Boolean(_loc3_)))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc15_)
                                       {
                                          addr352:
                                          if(!_loc14_)
                                          {
                                             §§push(_loc6_);
                                             if(_loc15_)
                                             {
                                                §§push(_loc7_);
                                                if(!_loc14_)
                                                {
                                                   addr540:
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc14_)
                                                   {
                                                      addr399:
                                                      §§push(§§pop());
                                                      if(_loc15_ || Boolean(_loc2_))
                                                      {
                                                         _loc8_ = §§pop();
                                                         if(!_loc14_)
                                                         {
                                                            addr335:
                                                            §§push(_loc3_);
                                                            if(!_loc14_)
                                                            {
                                                               break loop0;
                                                            }
                                                            addr468:
                                                            §§push(this._data);
                                                            break loop1;
                                                         }
                                                      }
                                                      §§push(_loc3_);
                                                      if(_loc15_ || Boolean(_loc3_))
                                                      {
                                                         if(§§pop() > 1)
                                                         {
                                                            if(!_loc14_)
                                                            {
                                                               §§push(_loc3_);
                                                               if(!_loc14_)
                                                               {
                                                                  §§push(§§pop() - 1);
                                                                  if(_loc15_ || _loc1_)
                                                                  {
                                                                  }
                                                                  addr545:
                                                                  §§push(§§pop() + §§pop() * _loc4_);
                                                                  if(_loc14_)
                                                                  {
                                                                     addr576:
                                                                     _loc1_ = §§pop();
                                                                  }
                                                               }
                                                               addr427:
                                                               §§push(§§pop() * §§pop());
                                                               if(!_loc14_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!(_loc14_ && Boolean(_loc2_)))
                                                                  {
                                                                     addr438:
                                                                     _loc10_ = §§pop();
                                                                     if(_loc15_ || Boolean(_loc3_))
                                                                     {
                                                                        addr446:
                                                                        §§push(_loc3_);
                                                                        if(_loc15_ || Boolean(_loc3_))
                                                                        {
                                                                           addr455:
                                                                           §§push(§§pop() > 0);
                                                                           if(!_loc14_)
                                                                           {
                                                                              addr458:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc14_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc15_ || Boolean(_loc3_))
                                                                                 {
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(_loc2_);
                                                                                 if(_loc15_ || Boolean(_loc2_))
                                                                                 {
                                                                                    §§push(§§pop());
                                                                                    if(_loc15_ || Boolean(_loc3_))
                                                                                    {
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§pop();
                                                                           if(_loc15_)
                                                                           {
                                                                              §§push(_loc3_);
                                                                              if(!_loc14_)
                                                                              {
                                                                                 §§goto(addr468);
                                                                              }
                                                                           }
                                                                        }
                                                                        addr573:
                                                                        §§push(§§pop());
                                                                        if(!_loc14_)
                                                                        {
                                                                           §§goto(addr576);
                                                                        }
                                                                        §§goto(addr578);
                                                                     }
                                                                     §§goto(addr516);
                                                                  }
                                                               }
                                                               addr508:
                                                               _loc11_ = §§pop();
                                                               if(!(_loc14_ && _loc1_))
                                                               {
                                                                  addr516:
                                                                  §§push(_loc9_);
                                                                  if(_loc15_ || Boolean(_loc3_))
                                                                  {
                                                                     §§push(_loc10_);
                                                                     if(!(_loc14_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(§§pop() + §§pop());
                                                                        if(_loc14_ && Boolean(this))
                                                                        {
                                                                        }
                                                                     }
                                                                     §§goto(addr545);
                                                                  }
                                                                  §§goto(addr578);
                                                               }
                                                            }
                                                            addr505:
                                                            §§push(§§pop());
                                                            if(_loc15_)
                                                            {
                                                               §§goto(addr508);
                                                            }
                                                            §§goto(addr578);
                                                         }
                                                         else
                                                         {
                                                            §§push(0);
                                                         }
                                                      }
                                                      §§goto(addr427);
                                                      §§push(§§pop());
                                                   }
                                                   §§push(_loc11_);
                                                   if(_loc15_)
                                                   {
                                                   }
                                                   §§goto(addr545);
                                                }
                                                §§goto(addr427);
                                                §§push(§§pop());
                                             }
                                          }
                                          §§push(_loc2_);
                                          if(_loc15_ || _loc1_)
                                          {
                                          }
                                          addr578:
                                          return §§pop();
                                       }
                                       §§goto(addr482);
                                    }
                                    else
                                    {
                                       §§push(0);
                                       if(!(_loc14_ && Boolean(_loc2_)))
                                       {
                                          §§goto(addr377);
                                       }
                                    }
                                    §§goto(addr335);
                                 }
                              }
                              §§goto(addr455);
                           }
                        }
                        addr117:
                        §§push(this._data.progressSteps.length - 1);
                        if(_loc15_)
                        {
                           §§push(§§pop() * 2);
                        }
                        §§push(§§pop() / §§pop());
                        if(_loc15_)
                        {
                           §§push(§§pop());
                        }
                        _loc2_ = §§pop();
                        if(_loc14_ && _loc1_)
                        {
                        }
                        §§goto(addr151);
                     }
                  }
               }
               §§goto(addr446);
               §§push(_loc1_);
            }
            §§push(§§pop().currentProgress);
            if(_loc15_ || Boolean(_loc2_))
            {
               §§push(this._data);
               if(_loc15_)
               {
                  if(§§pop() < §§pop().progressSteps[this._data.progressSteps.length - 1])
                  {
                     if(_loc15_ || Boolean(_loc3_))
                     {
                        §§push(100);
                        if(!_loc14_)
                        {
                           §§goto(addr117);
                        }
                        addr141:
                        _loc3_ = §§pop();
                        if(!(_loc14_ && Boolean(_loc2_)))
                        {
                           §§goto(addr149);
                        }
                        §§goto(addr151);
                     }
                  }
                  else
                  {
                     §§push(100);
                  }
                  §§goto(addr573);
               }
               §§goto(addr117);
            }
            §§goto(addr150);
         }
         §§push(0);
         if(!_loc14_)
         {
            §§goto(addr141);
         }
         §§goto(addr151);
      }
      
      private function calculateAdjustedBarProgress() : Number
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc2_:* = NaN;
         var _loc3_:* = 0;
         var _loc4_:* = NaN;
         var _loc5_:* = 0;
         var _loc6_:* = NaN;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:* = NaN;
         var _loc11_:* = 0;
         var _loc12_:* = 0;
         §§push(0.00001);
         if(!(_loc13_ && Boolean(_loc3_)))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(_loc14_)
         {
            §§push(this._data);
            if(_loc14_ || Boolean(_loc2_))
            {
               if(§§pop().progressSteps.length)
               {
                  if(_loc14_)
                  {
                     §§push(this._data);
                     if(_loc14_)
                     {
                     }
                     addr80:
                     §§push(§§pop().currentProgress);
                     if(_loc14_ || _loc1_)
                     {
                        §§push(this._data);
                        if(_loc14_ || _loc1_)
                        {
                           if(§§pop() < §§pop().progressSteps[this._data.progressSteps.length - 1])
                           {
                              if(_loc13_ && Boolean(_loc2_))
                              {
                              }
                              addr164:
                              loop0:
                              while(true)
                              {
                                 §§push(_loc5_);
                                 if(!(_loc13_ && _loc1_))
                                 {
                                    while(true)
                                    {
                                       if(§§pop() < this._data.progressSteps.length)
                                       {
                                          §§push(this._data);
                                          if(!(_loc13_ && _loc1_))
                                          {
                                             if(§§pop().progressSteps[_loc5_] <= this._data.currentProgress)
                                             {
                                                if(_loc14_ || _loc1_)
                                                {
                                                   _loc3_++;
                                                   if(_loc14_ || Boolean(_loc2_))
                                                   {
                                                      _loc5_++;
                                                      if(_loc14_ || _loc1_)
                                                      {
                                                         continue loop0;
                                                      }
                                                      §§goto(addr509);
                                                   }
                                                   else
                                                   {
                                                      addr284:
                                                      §§push(this.getProgressInInterval(_loc11_,_loc12_,this._data.currentProgress));
                                                      if(!(_loc13_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc14_)
                                                         {
                                                            _loc4_ = §§pop();
                                                            if(_loc14_)
                                                            {
                                                               §§goto(addr335);
                                                            }
                                                            §§goto(addr522);
                                                         }
                                                         §§goto(addr498);
                                                      }
                                                   }
                                                   §§goto(addr555);
                                                }
                                                §§goto(addr418);
                                             }
                                             else
                                             {
                                                §§push(_loc3_);
                                                if(!(_loc14_ || Boolean(_loc3_)))
                                                {
                                                   continue;
                                                }
                                                §§push(0);
                                                if(!(_loc13_ && Boolean(this)))
                                                {
                                                   §§push(§§pop() == §§pop());
                                                   if(_loc14_ || _loc1_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!_loc13_)
                                                         {
                                                            §§push(0);
                                                            if(_loc14_ || Boolean(_loc2_))
                                                            {
                                                               addr255:
                                                               §§push(§§pop());
                                                               if(_loc14_)
                                                               {
                                                                  _loc11_ = §§pop();
                                                                  if(_loc14_ || _loc1_)
                                                                  {
                                                                  }
                                                                  §§goto(addr435);
                                                               }
                                                               break;
                                                            }
                                                            §§goto(addr394);
                                                         }
                                                         §§push(this._data);
                                                         if(_loc13_ && Boolean(_loc2_))
                                                         {
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(this._data);
                                                         if(!(_loc13_ && Boolean(_loc2_)))
                                                         {
                                                            §§push(int(§§pop().progressSteps[_loc3_ - 1]));
                                                            if(_loc14_ || _loc1_)
                                                            {
                                                               §§goto(addr255);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr351);
                                                   }
                                                   §§goto(addr427);
                                                }
                                                §§push(§§pop() > §§pop());
                                                if(_loc14_)
                                                {
                                                   §§goto(addr427);
                                                }
                                             }
                                             §§goto(addr519);
                                          }
                                          §§push(int(§§pop().progressSteps[_loc3_]));
                                          if(!_loc13_)
                                          {
                                             _loc12_ = §§pop();
                                             if(_loc14_)
                                             {
                                                §§goto(addr284);
                                             }
                                          }
                                          break;
                                       }
                                       if(_loc14_)
                                       {
                                          addr335:
                                          §§push(_loc2_);
                                          if(_loc14_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop());
                                             if(!_loc13_)
                                             {
                                                _loc6_ = §§pop();
                                                if(_loc14_)
                                                {
                                                   addr351:
                                                   §§push(this._data.progressSteps.length - 1);
                                                   if(!_loc13_)
                                                   {
                                                      §§push(0);
                                                      if(_loc14_)
                                                      {
                                                         §§push(§§pop() > §§pop());
                                                         if(!_loc13_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc14_)
                                                               {
                                                               }
                                                               addr631:
                                                            }
                                                            else
                                                            {
                                                               §§push(0);
                                                               if(!_loc13_)
                                                               {
                                                                  addr394:
                                                                  §§push(§§pop());
                                                                  if(_loc14_ || Boolean(_loc2_))
                                                                  {
                                                                     addr402:
                                                                     §§push(§§pop());
                                                                     if(_loc14_ || Boolean(_loc2_))
                                                                     {
                                                                        addr410:
                                                                        _loc7_ = §§pop();
                                                                        if(_loc14_ || Boolean(this))
                                                                        {
                                                                           addr418:
                                                                           §§push(_loc3_);
                                                                           if(!_loc13_)
                                                                           {
                                                                              break loop0;
                                                                           }
                                                                           addr517:
                                                                           addr519:
                                                                           addr518:
                                                                           if(§§pop() > 0)
                                                                           {
                                                                              if(!_loc13_)
                                                                              {
                                                                                 addr522:
                                                                                 §§push(_loc7_);
                                                                                 if(!(_loc14_ || _loc1_))
                                                                                 {
                                                                                    addr547:
                                                                                    §§push(§§pop());
                                                                                    if(!(_loc13_ && Boolean(this)))
                                                                                    {
                                                                                       addr555:
                                                                                       §§push(§§pop());
                                                                                       if(_loc14_ || Boolean(_loc3_))
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr638);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(_loc2_);
                                                                              if(!(_loc13_ && Boolean(_loc3_)))
                                                                              {
                                                                                 §§goto(addr547);
                                                                              }
                                                                           }
                                                                           _loc10_ = §§pop();
                                                                           if(_loc13_ && Boolean(_loc3_))
                                                                           {
                                                                           }
                                                                           §§goto(addr631);
                                                                        }
                                                                        addr435:
                                                                        §§push(_loc2_);
                                                                        if(_loc13_ && Boolean(_loc3_))
                                                                        {
                                                                        }
                                                                     }
                                                                     §§push(§§pop());
                                                                     if(_loc14_ || Boolean(this))
                                                                     {
                                                                        addr458:
                                                                        §§push(§§pop());
                                                                        if(_loc14_ || Boolean(this))
                                                                        {
                                                                           _loc8_ = §§pop();
                                                                           if(_loc13_)
                                                                           {
                                                                           }
                                                                           §§goto(addr509);
                                                                        }
                                                                        addr506:
                                                                        _loc9_ = §§pop();
                                                                        if(!_loc13_)
                                                                        {
                                                                           addr509:
                                                                           §§push(_loc3_);
                                                                           if(_loc14_ || Boolean(_loc2_))
                                                                           {
                                                                              §§goto(addr517);
                                                                           }
                                                                           §§goto(addr638);
                                                                        }
                                                                        §§goto(addr631);
                                                                     }
                                                                     §§goto(addr517);
                                                                  }
                                                                  §§goto(addr595);
                                                               }
                                                            }
                                                         }
                                                         addr427:
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc13_ && _loc1_))
                                                            {
                                                               §§goto(addr435);
                                                            }
                                                            §§goto(addr509);
                                                         }
                                                         else
                                                         {
                                                            §§push(0);
                                                            if(!_loc13_)
                                                            {
                                                               break;
                                                            }
                                                         }
                                                      }
                                                      addr475:
                                                      if(§§pop() > 1)
                                                      {
                                                         if(!(_loc13_ && Boolean(_loc2_)))
                                                         {
                                                            §§push(_loc3_);
                                                            if(_loc14_)
                                                            {
                                                               addr587:
                                                               §§push(§§pop() - 1);
                                                               if(_loc14_)
                                                               {
                                                                  addr491:
                                                                  §§push(§§pop());
                                                               }
                                                               §§push(§§pop() + §§pop());
                                                               if(_loc14_ || _loc1_)
                                                               {
                                                                  addr595:
                                                                  §§push(_loc10_);
                                                                  if(!(_loc13_ && Boolean(this)))
                                                                  {
                                                                     §§push(§§pop() * _loc4_);
                                                                  }
                                                                  §§push(§§pop() + §§pop());
                                                                  if(_loc14_ || Boolean(_loc3_))
                                                                  {
                                                                     addr620:
                                                                     §§push(§§pop());
                                                                     if(_loc14_ || Boolean(_loc3_))
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr638);
                                                            }
                                                            §§goto(addr495);
                                                         }
                                                         addr498:
                                                         §§push(§§pop());
                                                         if(!(_loc13_ && _loc1_))
                                                         {
                                                            §§goto(addr506);
                                                         }
                                                         §§goto(addr620);
                                                      }
                                                      else
                                                      {
                                                         §§push(0);
                                                      }
                                                      addr495:
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc13_)
                                                      {
                                                      }
                                                      addr638:
                                                      return §§pop();
                                                      §§push(§§pop());
                                                   }
                                                   §§push(§§pop());
                                                   if(_loc14_ || _loc1_)
                                                   {
                                                      addr538:
                                                      §§goto(addr555);
                                                   }
                                                   §§goto(addr638);
                                                }
                                                §§push(_loc8_);
                                                if(_loc13_ && Boolean(_loc2_))
                                                {
                                                   addr636:
                                                   _loc1_ = §§pop();
                                                }
                                             }
                                             _loc1_ = §§pop();
                                             if(!_loc13_)
                                             {
                                                §§goto(addr631);
                                             }
                                          }
                                          §§push(_loc9_);
                                          if(!(_loc13_ && _loc1_))
                                          {
                                             §§goto(addr587);
                                          }
                                          §§goto(addr595);
                                       }
                                       §§push(_loc7_);
                                       if(!_loc13_)
                                       {
                                          §§push(_loc3_);
                                          if(!_loc13_)
                                          {
                                             §§goto(addr475);
                                          }
                                          §§goto(addr587);
                                       }
                                       §§goto(addr538);
                                       §§push(100);
                                       if(!_loc13_)
                                       {
                                          §§push(§§pop() - _loc6_);
                                          if(!_loc13_)
                                          {
                                             §§push(this._data.progressSteps.length - 1);
                                             if(!(_loc13_ && _loc1_))
                                             {
                                                §§push(§§pop() / §§pop());
                                                if(!_loc13_)
                                                {
                                                   §§push(§§pop());
                                                   if(!_loc13_)
                                                   {
                                                      §§goto(addr402);
                                                   }
                                                   §§goto(addr351);
                                                }
                                                §§goto(addr538);
                                             }
                                             §§goto(addr491);
                                          }
                                          §§goto(addr410);
                                       }
                                       break;
                                    }
                                    §§push(§§pop());
                                    if(_loc14_)
                                    {
                                       §§goto(addr458);
                                    }
                                    §§goto(addr555);
                                 }
                                 break;
                              }
                              §§push(0);
                              if(!_loc13_)
                              {
                                 §§goto(addr424);
                              }
                              §§goto(addr518);
                           }
                           else
                           {
                              §§push(100);
                           }
                           §§push(§§pop());
                           if(!_loc13_)
                           {
                              §§goto(addr636);
                           }
                           §§goto(addr522);
                        }
                        addr122:
                        §§push(§§pop().progressSteps.length * 2);
                        if(_loc14_ || Boolean(this))
                        {
                           §§push(§§pop() - 1);
                        }
                        §§push(§§pop() / §§pop());
                        if(!_loc13_)
                        {
                           §§push(§§pop());
                        }
                        _loc2_ = §§pop();
                        if(!(_loc13_ && _loc1_))
                        {
                           §§push(0);
                           if(_loc14_ || Boolean(_loc3_))
                           {
                              addr154:
                              _loc3_ = §§pop();
                              if(_loc14_ || Boolean(_loc2_))
                              {
                              }
                              §§goto(addr164);
                           }
                        }
                     }
                     addr163:
                     _loc5_ = §§pop();
                     §§goto(addr164);
                  }
                  addr112:
                  §§push(100);
                  if(_loc14_ || Boolean(_loc2_))
                  {
                     §§goto(addr122);
                     §§push(this._data);
                  }
                  §§goto(addr163);
               }
               addr637:
               §§goto(addr522);
               §§push(_loc1_);
            }
            §§push(§§pop().currentProgress);
            if(_loc14_ || Boolean(_loc3_))
            {
               if(§§pop() > 0)
               {
                  if(!_loc13_)
                  {
                     §§goto(addr80);
                     §§push(this._data);
                  }
                  §§goto(addr112);
               }
               §§goto(addr637);
            }
            §§goto(addr154);
         }
         §§goto(addr80);
         §§push(0);
      }
      
      public function get clickedMarkerIndex() : int
      {
         return this._clickedMarkerIndex;
      }
   }
}

