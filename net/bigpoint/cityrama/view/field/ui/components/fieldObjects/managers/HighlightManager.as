package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.view.field.SecurityGradeHeatMapMediator;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IHighlightManager;
   import net.bigpoint.field3d.interfaces.IMatrixObject3dVo;
   
   public class HighlightManager implements IHighlightManager
   {
      public static const INMOVE_ALLOW_MOVE_TINT:String = "INMOVE_ALLOW_MOVE_TINT";
      
      public static const INMOVE_RANGE_TINT:String = "INMOVE_RANGE_TINT";
      
      public static const COLOR_RESET:String = "COLOR_RESET";
      
      public static const SECURITY_GOOD:String = "SECURITY_GOOD";
      
      public static const SECURITY_MEDIUM:String = "SECURITY_MEDIUM";
      
      public static const SECURITY_BAD:String = "SECURITY_BAD";
      
      private static const ACTIVE_COLOR:uint = 16777215;
      
      private static const INACTIVE_COLOR:uint = 16777215;
      
      private static const DESTROY_COLOR:uint = 16604766;
      
      private static const MOVE_COLOR:uint = 6152958;
      
      private static const SPECIAL_COLOR:uint = 16766976;
      
      private static const INMOVE_ALLOW_PLACEMENT:uint = 7143168;
      
      private static const INMOVE_DISALLOW_PLACEMENT:uint = 16604766;
      
      private static const INMOVE_IN_RANGE:uint = 6152958;
      
      private static const IMROVEABLE:uint = 16777215;
      
      private static const RESET_TINT:uint = 0;
      
      private static const HIGHLIGHT_DESTROY:String = "destroy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         INMOVE_ALLOW_MOVE_TINT = "INMOVE_ALLOW_MOVE_TINT";
         if(_loc1_)
         {
         }
         §§goto(addr172);
      }
      
      public static const INMOVE_DISALLOW_TINT:String = "INMOVE_DISALLOW_TINT";
      
      if(_loc1_ || _loc2_)
      {
         INMOVE_RANGE_TINT = "INMOVE_RANGE_TINT";
         if(_loc1_ || HighlightManager)
         {
            COLOR_RESET = "COLOR_RESET";
            if(_loc1_ || HighlightManager)
            {
               SECURITY_GOOD = "SECURITY_GOOD";
               if(!_loc2_)
               {
                  SECURITY_MEDIUM = "SECURITY_MEDIUM";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr154);
               }
               §§goto(addr87);
            }
            INMOVE_IN_RANGE = 6152958;
            if(_loc1_ || HighlightManager)
            {
               §§goto(addr137);
            }
         }
         SECURITY_BAD = "SECURITY_BAD";
         if(_loc1_ || HighlightManager)
         {
            ACTIVE_COLOR = 16777215;
            if(_loc1_)
            {
               INACTIVE_COLOR = 16777215;
               if(!_loc2_)
               {
                  addr87:
                  DESTROY_COLOR = 16604766;
                  if(_loc1_)
                  {
                     addr92:
                     MOVE_COLOR = 6152958;
                     if(!_loc2_)
                     {
                        addr97:
                        SPECIAL_COLOR = 16766976;
                        if(!(_loc2_ && HighlightManager))
                        {
                           INMOVE_ALLOW_PLACEMENT = 7143168;
                           if(!(_loc2_ && _loc1_))
                           {
                              INMOVE_DISALLOW_PLACEMENT = 16604766;
                              if(_loc2_ && HighlightManager)
                              {
                              }
                           }
                           addr137:
                           IMROVEABLE = 16777215;
                           if(!(_loc2_ && _loc1_))
                           {
                              addr154:
                              RESET_TINT = 0;
                              if(_loc2_)
                              {
                              }
                              §§goto(addr172);
                           }
                        }
                     }
                     HIGHLIGHT_DESTROY = "destroy";
                  }
                  §§goto(addr172);
               }
               §§goto(addr97);
            }
            §§goto(addr92);
         }
         §§goto(addr172);
      }
      
      private static const HIGHLIGHT_MOVE:String = "move";
      
      if(!(_loc2_ && _loc2_))
      {
         §§goto(addr92);
      }
      addr172:
      
      private var _lastApplicationMode:String;
      
      private var _billboardObjectVo:BillboardObjectVo;
      
      private var _target:DisplayObject;
      
      private var _lastState:String;
      
      private var _selectedFilter:String;
      
      private var _selectedTint:uint;
      
      private var _lastTint:uint;
      
      private var _filterDic:Dictionary;
      
      private var _isVisible:Boolean;
      
      private var _isDirty:Boolean;
      
      public function HighlightManager()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(!_loc1_)
            {
               this._filterDic = new Dictionary();
            }
         }
      }
      
      public function prepareHighlightManager(param1:IMatrixObject3dVo, param2:DisplayObject) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._billboardObjectVo = param1 as BillboardObjectVo;
            if(!(_loc3_ && _loc3_))
            {
               this._target = param2;
               if(_loc4_)
               {
                  this.prepareGlowFilter();
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               §§goto(addr69);
            }
            §§goto(addr66);
         }
         this._selectedTint = RESET_TINT;
         if(_loc4_)
         {
            addr66:
            this._lastTint = RESET_TINT;
            §§goto(addr69);
         }
         addr69:
      }
      
      public function invalidateHighlightManager(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || _loc3_)
         {
            this.nullCheck("HighlightManager, prepare before invalidate!");
            if(!(_loc5_ && Boolean(param1)))
            {
               this.checkForState(param1);
               if(_loc4_ || Boolean(this))
               {
                  this.checkVisibility(param2);
               }
            }
         }
         §§push(this.checkTint(param2));
         if(_loc4_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(!(_loc5_ && param2))
         {
            this.checkData();
            if(_loc4_ || param2)
            {
               §§push(this._isDirty);
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr146);
               }
               if(§§pop())
               {
                  if(!(_loc4_ || Boolean(param1)))
                  {
                     §§goto(addr138);
                  }
                  addr146:
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                        §§push(this._isVisible);
                        if(_loc4_)
                        {
                           if(§§pop())
                           {
                              if(_loc4_ || Boolean(this))
                              {
                              }
                           }
                           else
                           {
                              this.hideGlow();
                              if(_loc4_)
                              {
                                 addr138:
                                 this.setTint(0);
                                 if(_loc4_)
                                 {
                                    addr143:
                                    this._isDirty = false;
                                 }
                              }
                           }
                        }
                     }
                     this.setGlow(this._filterDic[this._selectedFilter]);
                     if(!_loc5_)
                     {
                        §§push(_loc3_);
                     }
                  }
                  return;
               }
            }
            addr133:
            §§goto(addr143);
         }
         this.setTint(this._selectedTint);
         if(!_loc5_)
         {
            §§goto(addr133);
         }
         §§goto(addr143);
      }
      
      private function prepareGlowFilter() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._filterDic["active"] = new GlowFilter(ACTIVE_COLOR,1,6,6,100,1);
            if(!(_loc2_ && _loc2_))
            {
               this._filterDic["inactive"] = new GlowFilter(INACTIVE_COLOR,1,6,6,100,1);
               if(!(_loc2_ && _loc2_))
               {
                  this._filterDic["destroy"] = new GlowFilter(DESTROY_COLOR,1,6,6,100,1);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._filterDic["move"] = new GlowFilter(MOVE_COLOR,1,6,6,100,1);
                     if(_loc1_ || Boolean(this))
                     {
                     }
                     §§goto(addr165);
                  }
                  this._filterDic["allow_move"] = new GlowFilter(INMOVE_ALLOW_PLACEMENT,1,6,6,100,1);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr145);
               }
               this._filterDic["disallow_move"] = new GlowFilter(INMOVE_DISALLOW_PLACEMENT,1,6,6,100,1);
               if(_loc2_)
               {
               }
               §§goto(addr165);
            }
            this._filterDic["inrange"] = new GlowFilter(INMOVE_IN_RANGE,1,6,6,100,1);
            if(!_loc2_)
            {
               addr145:
               this._filterDic["security_good"] = new GlowFilter(SecurityGradeHeatMapMediator.GREEN,1,6,6,100,1);
               if(!(_loc2_ && _loc2_))
               {
                  addr165:
                  this._filterDic["security_medium"] = new GlowFilter(SecurityGradeHeatMapMediator.YELLOW,1,6,6,100,1);
                  if(_loc2_ && _loc1_)
                  {
                  }
                  §§goto(addr212);
               }
               addr212:
               this._filterDic["improvement"] = new GlowFilter(ACTIVE_COLOR,1,6,6,100,1);
               return;
            }
            §§goto(addr165);
         }
         this._filterDic["security_bad"] = new GlowFilter(SecurityGradeHeatMapMediator.RED,1,6,6,100,1);
         if(_loc1_ || _loc2_)
         {
         }
         §§goto(addr165);
      }
      
      private function checkData() : void
      {
      }
      
      private function checkVisibility(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._isVisible == param1)
            {
               if(_loc2_)
               {
                  return;
               }
            }
            §§goto(addr44);
         }
         this._isDirty = true;
         if(_loc2_)
         {
            this._isVisible = param1;
         }
         addr44:
      }
      
      private function checkForState(param1:String) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            if(this._lastState == param1)
            {
               if(_loc4_ || _loc3_)
               {
                  return;
               }
            }
            else
            {
               this._isDirty = true;
               if(_loc3_)
               {
               }
            }
            var _loc2_:* = param1;
            if(_loc4_)
            {
               §§push(ApplicationModeProxy.MODE_NORMAL);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(_loc2_);
                  if(_loc4_ || Boolean(this))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc4_)
                        {
                           §§push(0);
                           if(_loc3_ && Boolean(this))
                           {
                              addr519:
                           }
                        }
                        §§goto(addr524);
                     }
                     else
                     {
                        §§push(ApplicationModeProxy.MODE_DESTROY);
                        if(_loc4_)
                        {
                           §§push(_loc2_);
                           if(_loc4_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    §§push(1);
                                    if(_loc3_ && _loc3_)
                                    {
                                       addr468:
                                    }
                                 }
                                 else
                                 {
                                    addr437:
                                    §§push(6);
                                    if(_loc4_ || Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ApplicationModeProxy.MODE_MOVE);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(_loc2_);
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                             §§push(2);
                                             if(!(_loc4_ || Boolean(param1)))
                                             {
                                                addr491:
                                             }
                                          }
                                          else
                                          {
                                             addr358:
                                             §§push(3);
                                             if(_loc3_ && _loc3_)
                                             {
                                                addr389:
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(INMOVE_ALLOW_MOVE_TINT);
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                             §§push(_loc2_);
                                             if(_loc3_ && Boolean(param1))
                                             {
                                             }
                                             addr383:
                                             if(§§pop() === §§pop())
                                             {
                                                if(!_loc3_)
                                                {
                                                   addr386:
                                                   §§push(4);
                                                   if(_loc4_)
                                                   {
                                                      §§goto(addr389);
                                                   }
                                                   else
                                                   {
                                                      addr511:
                                                   }
                                                }
                                                else
                                                {
                                                   addr409:
                                                   §§push(5);
                                                   if(_loc3_ && Boolean(this))
                                                   {
                                                      §§goto(addr519);
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(INMOVE_RANGE_TINT);
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   addr398:
                                                   §§push(_loc2_);
                                                   if(!_loc3_)
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(_loc4_ || _loc3_)
                                                         {
                                                            §§goto(addr409);
                                                         }
                                                         else
                                                         {
                                                            addr465:
                                                            §§push(7);
                                                            if(!_loc3_)
                                                            {
                                                               §§goto(addr468);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr491);
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(COLOR_RESET);
                                                         if(_loc3_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   addr505:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc4_)
                                                      {
                                                         addr508:
                                                         §§push(9);
                                                         if(!_loc3_)
                                                         {
                                                            §§goto(addr511);
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr515:
                                                      if(ApplicationModeProxy.MODE_IMPROVEMENT !== _loc2_)
                                                      {
                                                         §§push(11);
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          §§push(_loc2_);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   §§goto(addr437);
                                                }
                                                else
                                                {
                                                   §§goto(addr508);
                                                }
                                             }
                                             else
                                             {
                                                §§push(SECURITY_GOOD);
                                                if(_loc4_)
                                                {
                                                }
                                             }
                                          }
                                          §§goto(addr505);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr524);
                           }
                           §§goto(addr480);
                        }
                        addr477:
                        §§push(_loc2_);
                        if(!_loc3_)
                        {
                           addr480:
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc4_ || Boolean(this)))
                              {
                                 §§goto(addr508);
                              }
                           }
                           else
                           {
                              §§push(SECURITY_BAD);
                              if(_loc4_)
                              {
                                 addr495:
                                 §§push(_loc2_);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr505);
                                 }
                              }
                              §§goto(addr515);
                           }
                           §§goto(addr524);
                        }
                        §§goto(addr505);
                     }
                     §§goto(addr524);
                  }
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§goto(addr358);
                     }
                     else
                     {
                        §§goto(addr386);
                     }
                  }
                  else
                  {
                     §§push(INMOVE_DISALLOW_TINT);
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(_loc2_);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr383);
                        }
                        addr457:
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_ || _loc3_)
                           {
                              §§goto(addr465);
                           }
                           else
                           {
                              §§goto(addr508);
                           }
                        }
                        else
                        {
                           §§push(SECURITY_MEDIUM);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§goto(addr477);
                           }
                           §§goto(addr495);
                        }
                     }
                     §§goto(addr398);
                  }
                  §§goto(addr524);
               }
               §§push(_loc2_);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr457);
               }
               §§goto(addr515);
            }
            §§push(8);
            if(_loc4_)
            {
               §§goto(addr491);
            }
            else
            {
               §§goto(addr511);
            }
            addr38:
         }
         this._lastState = param1;
         §§goto(addr38);
      }
      
      private function checkTint(param1:Boolean) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(this._selectedTint != this._lastTint)
            {
               if(_loc3_ || param1)
               {
               }
               §§goto(addr40);
            }
            addr40:
            return §§pop();
            §§push(false);
         }
         §§push(true);
         if(_loc3_)
         {
            return §§pop();
         }
         §§goto(addr40);
      }
      
      private function setGlow(param1:GlowFilter) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._target.filters = [param1];
         }
      }
      
      private function setTint(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._lastTint = param1;
            if(_loc2_)
            {
               if(param1 == RESET_TINT)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               else
               {
                  TweenMax.to(this._target,0,{"colorTransform":{
                     "tint":param1,
                     "tintAmount":0.5
                  }});
               }
               §§goto(addr76);
            }
            TweenMax.to(this._target,0,{"colorTransform":{
               "tint":param1,
               "tintAmount":0
            }});
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr76);
         }
         addr76:
      }
      
      private function hideGlow() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._target.filters = [];
         }
      }
      
      private function nullCheck(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(this._billboardObjectVo == null);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     §§pop();
                     if(!_loc2_)
                     {
                        §§push(this._target == null);
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(_loc3_)
               {
                  throw new RamaCityError(param1);
               }
            }
         }
      }
   }
}

