package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IHighlightManager;
   import net.bigpoint.field3d.interfaces.IMatrixObject3dVo;
   
   public class HighlightManagerExtended implements IHighlightManager
   {
      public static const INMOVE_ALLOW_MOVE_TINT:String = "INMOVE_ALLOW_MOVE_TINT";
      
      public static const INMOVE_DISALLOW_TINT:String = "INMOVE_DISALLOW_TINT";
      
      public static const INMOVE_RANGE_TINT:String = "INMOVE_RANGE_TINT";
      
      public static const COLOR_RESET:String = "COLOR_RESET";
      
      private static const ACTIVE_COLOR:uint = 16777215;
      
      private static const INACTIVE_COLOR:uint = 16777215;
      
      private static const DESTROY_COLOR:uint = 16604766;
      
      private static const MOVE_COLOR:uint = 6152958;
      
      private static const SPECIAL_COLOR:uint = 16766976;
      
      private static const INMOVE_ALLOW_PLACEMENT:uint = 7143168;
      
      private static const INMOVE_DISALLOW_PLACEMENT:uint = 16604766;
      
      private static const INMOVE_IN_RANGE:uint = 6152958;
      
      private static const RESET_TINT:uint = 0;
      
      private static const HIGHLIGHT_DESTROY:String = "destroy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         INMOVE_ALLOW_MOVE_TINT = "INMOVE_ALLOW_MOVE_TINT";
         if(!_loc2_)
         {
            INMOVE_DISALLOW_TINT = "INMOVE_DISALLOW_TINT";
            if(!(_loc2_ && HighlightManagerExtended))
            {
               INMOVE_RANGE_TINT = "INMOVE_RANGE_TINT";
               if(_loc1_)
               {
                  COLOR_RESET = "COLOR_RESET";
                  if(_loc1_ || _loc1_)
                  {
                     ACTIVE_COLOR = 16777215;
                     if(_loc1_)
                     {
                     }
                     §§goto(addr142);
                  }
                  §§goto(addr97);
               }
            }
            INACTIVE_COLOR = 16777215;
            if(_loc1_)
            {
               DESTROY_COLOR = 16604766;
               if(_loc1_ || HighlightManagerExtended)
               {
                  MOVE_COLOR = 6152958;
                  if(_loc1_)
                  {
                     SPECIAL_COLOR = 16766976;
                     if(!(_loc2_ && HighlightManagerExtended))
                     {
                        INMOVE_ALLOW_PLACEMENT = 7143168;
                        if(_loc2_ && _loc1_)
                        {
                        }
                     }
                     addr97:
                     INMOVE_DISALLOW_PLACEMENT = 16604766;
                     if(!(_loc2_ && HighlightManagerExtended))
                     {
                        addr107:
                        INMOVE_IN_RANGE = 6152958;
                        if(_loc1_ || _loc2_)
                        {
                           addr124:
                           RESET_TINT = 0;
                           if(_loc1_)
                           {
                           }
                        }
                     }
                     §§goto(addr142);
                  }
               }
               §§goto(addr124);
            }
            §§goto(addr107);
         }
         §§goto(addr139);
      }
      
      private static const HIGHLIGHT_MOVE:String = "move";
      
      if(!(_loc2_ && _loc1_))
      {
         addr139:
         HIGHLIGHT_DESTROY = "destroy";
         §§goto(addr142);
      }
      addr142:
      
      private var _lastApplicationMode:String;
      
      private var _billboardObjectVo:BillboardObjectVo;
      
      private var _target:SmartObjectContainer;
      
      private var _lastState:String;
      
      private var _selectedFilter:String;
      
      private var _selectedTint:uint;
      
      private var _lastTint:uint;
      
      private var _filterDic:Dictionary;
      
      private var _isVisible:Boolean;
      
      private var _isDirty:Boolean;
      
      public function HighlightManagerExtended()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!_loc2_)
            {
               this._filterDic = new Dictionary();
            }
         }
      }
      
      public function prepareHighlightManager(param1:IMatrixObject3dVo, param2:DisplayObject) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            this._billboardObjectVo = param1 as BillboardObjectVo;
            if(_loc3_ || Boolean(param2))
            {
               this._target = param2 as SmartObjectContainer;
               if(_loc4_)
               {
               }
               addr57:
               this._selectedTint = RESET_TINT;
               if(!_loc4_)
               {
                  this._lastTint = RESET_TINT;
               }
            }
            §§goto(addr65);
         }
         this.prepareGlowFilter();
         if(_loc3_)
         {
            §§goto(addr57);
         }
         addr65:
      }
      
      public function invalidateHighlightManager(param1:String, param2:Boolean = true) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:Sprite = null;
         if(_loc5_ || param2)
         {
            this.nullCheck("HighlightManager, prepare before invalidate!");
            if(_loc5_)
            {
               this.checkForState(param1);
               if(!(_loc6_ && Boolean(param1)))
               {
                  this.checkVisibility(param2);
               }
            }
         }
         §§push(this.checkTint(param2));
         if(!_loc6_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(!(_loc6_ && Boolean(this)))
         {
            this.checkData();
            if(!_loc6_)
            {
               §§push(this._isDirty);
               if(!(_loc6_ && Boolean(param1)))
               {
                  if(§§pop())
                  {
                     if(!_loc6_)
                     {
                        §§push(this._isVisible);
                        if(_loc5_ || Boolean(this))
                        {
                        }
                        addr293:
                        if(§§pop())
                        {
                           if(_loc5_ || Boolean(this))
                           {
                           }
                        }
                        this._isDirty = false;
                        addr301:
                     }
                     addr196:
                     _loc4_ = new ExpansionBox6_6();
                     addr268:
                     _loc4_.name = "highlight";
                     if(_loc5_)
                     {
                        this._target.addChildAt(_loc4_,0);
                        if(!(_loc6_ && Boolean(this)))
                        {
                           addr292:
                           §§goto(addr293);
                           §§push(_loc3_);
                        }
                     }
                     §§goto(addr301);
                  }
                  §§goto(addr314);
               }
               if(§§pop())
               {
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§push(this._billboardObjectVo);
                     if(!_loc6_)
                     {
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              §§push(this._billboardObjectVo);
                              if(_loc5_ || Boolean(this))
                              {
                                 §§push(§§pop() is ExpansionFieldObjectVo);
                                 if(_loc5_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc6_)
                                       {
                                       }
                                    }
                                 }
                                 addr256:
                                 if(§§pop())
                                 {
                                    if(!(_loc6_ && Boolean(this)))
                                    {
                                       §§pop();
                                       if(!_loc6_)
                                       {
                                          addr246:
                                          §§push(this._billboardObjectVo);
                                       }
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc5_)
                                    {
                                       _loc4_ = new ExpansionBox14_7();
                                    }
                                    §§goto(addr293);
                                 }
                                 else
                                 {
                                    _loc4_ = new ExpansionBox7_7();
                                 }
                              }
                           }
                        }
                        §§goto(addr268);
                     }
                     addr252:
                     §§push((§§pop() as ExpansionFieldObjectVo).configOrigin.sy == 14);
                     if(_loc5_)
                     {
                        §§goto(addr256);
                     }
                  }
                  §§goto(addr293);
               }
               else
               {
                  this.hideGlow();
                  if(_loc5_ || Boolean(param1))
                  {
                     §§goto(addr293);
                  }
               }
               addr314:
               return;
            }
         }
         §§push(this._billboardObjectVo);
         if(!_loc6_)
         {
            §§push((§§pop() as ExpansionFieldObjectVo).configOrigin);
            if(_loc5_)
            {
               §§push(§§pop().sx);
               if(_loc5_ || _loc3_)
               {
                  §§push(6);
                  if(_loc5_ || _loc3_)
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc5_ || _loc3_)
                     {
                        §§push(§§pop());
                        if(!_loc6_)
                        {
                           if(§§pop())
                           {
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§pop();
                                 if(_loc5_)
                                 {
                                    §§push(this._billboardObjectVo);
                                    if(_loc5_)
                                    {
                                       §§push((§§pop() as ExpansionFieldObjectVo).configOrigin);
                                       if(_loc5_ || Boolean(this))
                                       {
                                       }
                                       addr210:
                                       §§push(§§pop().sx);
                                       if(_loc5_ || Boolean(this))
                                       {
                                       }
                                       §§goto(addr252);
                                    }
                                 }
                                 §§goto(addr246);
                              }
                              §§goto(addr256);
                           }
                        }
                        §§goto(addr256);
                     }
                     addr193:
                     if(§§pop())
                     {
                        if(!_loc6_)
                        {
                           §§goto(addr196);
                        }
                        §§goto(addr292);
                     }
                     else
                     {
                        §§push(this._billboardObjectVo);
                        if(_loc5_)
                        {
                           §§push((§§pop() as ExpansionFieldObjectVo).configOrigin);
                           if(_loc5_)
                           {
                              §§goto(addr210);
                           }
                           §§goto(addr252);
                        }
                     }
                     §§goto(addr293);
                  }
                  addr226:
                  §§push(§§pop() == §§pop());
                  if(_loc6_ && Boolean(param1))
                  {
                  }
                  §§goto(addr256);
               }
               addr218:
               §§push(7);
               if(_loc5_ || Boolean(this))
               {
                  §§goto(addr226);
               }
               §§goto(addr252);
            }
            §§push(§§pop().sy);
            if(_loc5_ || param2)
            {
               §§push(6);
               if(_loc5_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc5_)
                  {
                     §§goto(addr193);
                  }
                  §§goto(addr293);
               }
               §§goto(addr226);
            }
            §§goto(addr218);
         }
         §§goto(addr252);
      }
      
      private function prepareGlowFilter() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._filterDic["active"] = new GlowFilter(ACTIVE_COLOR,1,5,5,100,1);
            if(_loc1_)
            {
               this._filterDic["inactive"] = new GlowFilter(INACTIVE_COLOR,1,5,5,100,1);
               if(_loc1_ || _loc1_)
               {
               }
               this._filterDic["disallow_move"] = new GlowFilter(INMOVE_DISALLOW_PLACEMENT,1,5,5,100,1);
               §§goto(addr107);
            }
            addr93:
            this._filterDic["allow_move"] = new GlowFilter(INMOVE_ALLOW_PLACEMENT,1,5,5,100,1);
            if(_loc1_)
            {
               §§goto(addr107);
            }
            §§goto(addr133);
         }
         this._filterDic["destroy"] = new GlowFilter(DESTROY_COLOR,1,5,5,100,1);
         if(_loc1_ || Boolean(this))
         {
            this._filterDic["move"] = new GlowFilter(MOVE_COLOR,1,5,5,100,1);
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr93);
            }
            §§goto(addr107);
         }
         addr107:
         if(!(_loc2_ && Boolean(this)))
         {
            addr133:
            this._filterDic["inrange"] = new GlowFilter(INMOVE_IN_RANGE,1,5,5,100,1);
         }
      }
      
      private function checkData() : void
      {
      }
      
      private function checkVisibility(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(this._isVisible == param1)
            {
               if(_loc3_)
               {
                  return;
               }
            }
            else
            {
               this._isDirty = true;
               if(_loc2_)
               {
               }
            }
            §§goto(addr40);
         }
         this._isVisible = param1;
         addr40:
      }
      
      private function checkForState(param1:String) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            if(this._lastState == param1)
            {
               if(_loc3_)
               {
               }
            }
            else
            {
               this._isDirty = true;
               if(!(_loc3_ && _loc3_))
               {
                  this._lastState = param1;
               }
            }
            var _loc2_:* = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(ApplicationModeProxy.MODE_NORMAL);
               if(!_loc3_)
               {
                  §§push(_loc2_);
                  if(!_loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§push(0);
                           if(!(_loc4_ || Boolean(_loc2_)))
                           {
                              addr338:
                           }
                        }
                        §§goto(addr355);
                     }
                     else
                     {
                        §§push(ApplicationModeProxy.MODE_DESTROY);
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                        addr312:
                        §§push(_loc2_);
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           addr320:
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_)
                              {
                                 addr323:
                                 §§push(5);
                                 if(!(_loc3_ && Boolean(param1)))
                                 {
                                    §§goto(addr338);
                                 }
                              }
                              §§goto(addr355);
                           }
                           else
                           {
                              addr340:
                              §§push(COLOR_RESET);
                              §§push(_loc2_);
                           }
                        }
                     }
                  }
                  §§goto(addr341);
               }
               §§push(_loc2_);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(1);
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                     else
                     {
                        addr282:
                        §§push(3);
                        if(_loc4_ || Boolean(param1))
                        {
                           addr290:
                        }
                        else
                        {
                           addr308:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationModeProxy.MODE_MOVE);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(_loc2_);
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(2);
                                 if(_loc3_ && Boolean(_loc2_))
                                 {
                                    §§goto(addr290);
                                 }
                              }
                              else
                              {
                                 §§goto(addr323);
                              }
                           }
                           else
                           {
                              §§push(INMOVE_ALLOW_MOVE_TINT);
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 §§push(_loc2_);
                                 if(_loc4_)
                                 {
                                 }
                                 addr341:
                                 if(§§pop() !== §§pop())
                                 {
                                    §§push(7);
                                 }
                                 §§goto(addr355);
                              }
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_)
                           {
                              §§goto(addr282);
                           }
                           else
                           {
                              addr300:
                              §§push(4);
                              if(!(_loc4_ || Boolean(_loc2_)))
                              {
                                 addr350:
                              }
                           }
                           §§goto(addr308);
                        }
                        else
                        {
                           §§push(INMOVE_DISALLOW_TINT);
                           if(_loc4_)
                           {
                              §§push(_loc2_);
                              if(_loc4_)
                              {
                              }
                              §§goto(addr320);
                           }
                           §§goto(addr312);
                        }
                     }
                     §§goto(addr340);
                  }
                  §§goto(addr355);
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§goto(addr300);
                  }
                  else
                  {
                     §§goto(addr323);
                  }
               }
               else
               {
                  §§push(INMOVE_RANGE_TINT);
                  if(_loc4_)
                  {
                     §§goto(addr312);
                  }
                  §§goto(addr340);
               }
               §§goto(addr355);
            }
            §§push(6);
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr350);
            }
            addr355:
            switch(§§pop())
            {
               case 0:
                  this._selectedFilter = "active";
                  if(!_loc3_)
                  {
                     this._selectedTint = RESET_TINT;
                     if(!_loc3_)
                     {
                        this._lastApplicationMode = param1;
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           break;
                        }
                     }
                     else
                     {
                        addr104:
                        this._lastApplicationMode = param1;
                        if(_loc3_)
                        {
                           addr138:
                           break;
                        }
                     }
                     addr109:
                     break;
                  }
                  addr126:
                  break;
               case 1:
                  this._selectedFilter = "destroy";
                  if(_loc4_)
                  {
                     this._selectedTint = RESET_TINT;
                     if(!_loc3_)
                     {
                        this._lastApplicationMode = param1;
                        if(_loc4_)
                        {
                           break;
                        }
                     }
                     else
                     {
                        addr94:
                        this._selectedTint = RESET_TINT;
                        if(_loc3_ && Boolean(_loc2_))
                        {
                           addr150:
                           break;
                        }
                        §§goto(addr104);
                     }
                     §§goto(addr109);
                  }
                  break;
               case 2:
                  this._selectedFilter = "move";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr94);
                  }
                  else
                  {
                     §§goto(addr126);
                  }
               case 3:
                  this._selectedFilter = "allow_move";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this._selectedTint = INMOVE_ALLOW_PLACEMENT;
                     if(_loc4_)
                     {
                        §§goto(addr126);
                     }
                     else
                     {
                        addr133:
                        this._selectedTint = INMOVE_DISALLOW_PLACEMENT;
                        if(!_loc4_)
                        {
                           addr162:
                           break;
                        }
                     }
                  }
                  §§goto(addr138);
               case 4:
                  this._selectedFilter = "disallow_move";
                  if(_loc4_)
                  {
                     §§goto(addr133);
                  }
                  §§goto(addr138);
               case 5:
                  this._selectedFilter = "inrange";
                  if(!_loc3_)
                  {
                     this._selectedTint = INMOVE_IN_RANGE;
                     if(!_loc3_)
                     {
                        §§goto(addr150);
                     }
                  }
                  break;
               case 6:
                  this._isVisible = false;
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr162);
                  }
            }
            return;
         }
      }
      
      private function checkTint(param1:Boolean) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            if(this._selectedTint != this._lastTint)
            {
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr49);
            }
            addr49:
            return §§pop();
            §§push(false);
         }
         §§push(true);
         if(!(_loc3_ && _loc3_))
         {
            return §§pop();
         }
         §§goto(addr49);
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
         if(!_loc3_)
         {
            this._lastTint = param1;
            if(!(_loc3_ && _loc3_))
            {
               if(param1 == RESET_TINT)
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     TweenMax.to(this._target,0,{"colorTransform":{
                        "tint":param1,
                        "tintAmount":0
                     }});
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               else
               {
                  TweenMax.to(this._target,0,{"colorTransform":{
                     "tint":param1,
                     "tintAmount":0.5
                  }});
               }
            }
         }
      }
      
      private function hideGlow() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:DisplayObject = null;
         var _loc2_:String = null;
         if(!_loc3_)
         {
            §§push(this._target);
            if(_loc4_ || Boolean(_loc1_))
            {
               §§push("highlight");
               if(_loc4_ || _loc3_)
               {
                  if(§§pop().getChildByName(§§pop()) != null)
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr59);
            }
            addr58:
            addr59:
            _loc1_ = §§pop().getChildByName(§§pop());
            if(!_loc3_)
            {
               _loc2_ = _loc1_.name;
               if(_loc4_ || Boolean(_loc1_))
               {
                  this._target.removeChild(_loc1_);
               }
            }
            addr79:
            return;
            §§push("highlight");
         }
         §§goto(addr58);
         §§push(this._target);
      }
      
      private function nullCheck(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this._billboardObjectVo == null);
            if(!(_loc2_ && Boolean(param1)))
            {
               if(!§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§pop();
                     §§goto(addr70);
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc2_ && _loc3_))
               {
                  addr70:
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this._target == null);
                  }
                  throw new RamaCityError(param1);
               }
            }
         }
      }
   }
}

