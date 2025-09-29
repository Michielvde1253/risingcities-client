package as3isolib.geom.transformations
{
   import as3isolib.geom.Pt;
   
   public class DefaultIsometricTransformation implements IAxonometricTransformation
   {
      private var radians:Number;
      
      private var ratio:Number = 2;
      
      private var bAxonometricAxesProjection:Boolean;
      
      private var bMaintainZAxisRatio:Boolean;
      
      private var axialProjection:Number;
      
      public function DefaultIsometricTransformation(param1:Boolean = false, param2:Boolean = false)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && param2))
         {
            this.axialProjection = Math.cos(Math.atan(0.5));
            if(!_loc3_)
            {
               super();
               if(_loc4_)
               {
                  this.bAxonometricAxesProjection = param1;
                  if(_loc4_)
                  {
                     this.bMaintainZAxisRatio = param2;
                  }
               }
            }
         }
      }
      
      public function screenToSpace(param1:Pt) : Pt
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(param1.z);
         if(!(_loc6_ && _loc2_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         §§push(param1.y - param1.x / this.ratio);
         if(_loc5_)
         {
            §§push(§§pop() + param1.z);
            if(_loc5_ || _loc3_)
            {
               §§push(§§pop());
            }
         }
         var _loc3_:* = §§pop();
         §§push(param1.x / this.ratio);
         if(!_loc6_)
         {
            §§push(§§pop() + param1.y + param1.z);
         }
         var _loc4_:* = §§pop();
         if(!(_loc6_ && _loc2_))
         {
            §§push(this.bAxonometricAxesProjection);
            if(!(_loc6_ && _loc3_))
            {
               §§push(!§§pop());
               if(_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        §§pop();
                        if(!_loc6_)
                        {
                           §§push(this.bMaintainZAxisRatio);
                           if(_loc6_)
                           {
                           }
                        }
                        addr109:
                        §§push(_loc2_);
                        if(_loc5_)
                        {
                           §§push(this.axialProjection);
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc5_)
                              {
                                 §§push(§§pop());
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc6_)
                                    {
                                    }
                                    addr161:
                                    §§push(_loc3_);
                                    if(_loc6_ && Boolean(this))
                                    {
                                    }
                                    addr187:
                                    _loc3_ = §§pop();
                                    return new Pt(_loc4_,_loc3_,_loc2_);
                                    addr186:
                                 }
                                 addr153:
                                 _loc4_ = §§pop();
                                 if(_loc6_ && Boolean(param1))
                                 {
                                 }
                                 §§goto(addr161);
                              }
                           }
                           addr147:
                           §§push(§§pop() / §§pop());
                           if(_loc5_)
                           {
                              addr150:
                              §§push(§§pop());
                              if(_loc5_)
                              {
                                 §§goto(addr153);
                              }
                              §§goto(addr186);
                           }
                           §§goto(addr187);
                        }
                        §§push(§§pop() / this.axialProjection);
                        if(_loc6_ && Boolean(this))
                        {
                        }
                        §§goto(addr161);
                     }
                  }
                  addr101:
                  if(§§pop())
                  {
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§goto(addr109);
                     }
                     §§goto(addr161);
                  }
               }
               §§push(§§pop());
               if(_loc5_)
               {
                  §§goto(addr101);
               }
            }
            addr137:
            if(§§pop())
            {
               if(!_loc6_)
               {
                  §§push(_loc4_);
                  if(!_loc6_)
                  {
                     §§push(this.axialProjection);
                     if(_loc5_)
                     {
                        §§goto(addr147);
                     }
                     §§goto(addr109);
                  }
                  §§goto(addr150);
               }
            }
            §§goto(addr161);
         }
         §§goto(addr137);
         §§push(this.bAxonometricAxesProjection);
      }
      
      public function spaceToScreen(param1:Pt) : Pt
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_)
         {
            §§push(this.bAxonometricAxesProjection);
            if(_loc5_ || Boolean(this))
            {
               addr48:
               §§push(!§§pop());
               if(!(_loc6_ && _loc3_))
               {
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        §§pop();
                        if(_loc5_ || _loc2_)
                        {
                        }
                        §§goto(addr101);
                     }
                  }
                  addr56:
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(param1))
                     {
                        §§push(param1);
                        §§push(param1.z);
                        if(!(_loc6_ && _loc2_))
                        {
                           §§push(§§pop() / this.axialProjection);
                        }
                        §§pop().z = §§pop();
                        if(_loc5_)
                        {
                        }
                        §§goto(addr101);
                     }
                  }
                  §§push(this.bAxonometricAxesProjection);
               }
               §§push(§§pop());
               if(!(_loc6_ && _loc3_))
               {
                  §§goto(addr56);
               }
            }
            if(§§pop())
            {
               if(_loc5_)
               {
                  param1.x *= this.axialProjection;
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr101);
            }
            addr101:
            param1.y *= this.axialProjection;
            §§push(param1.z);
            if(_loc5_)
            {
               §§push(§§pop());
            }
            var _loc2_:* = §§pop();
            §§push((param1.x + param1.y) / this.ratio);
            if(!_loc6_)
            {
               §§push(§§pop() - param1.z);
               if(!_loc6_)
               {
                  §§push(§§pop());
               }
            }
            var _loc3_:* = §§pop();
            §§push(param1.x - param1.y);
            if(_loc5_)
            {
               §§push(§§pop());
            }
            var _loc4_:* = §§pop();
            return new Pt(_loc4_,_loc3_,_loc2_);
         }
         §§push(this.bMaintainZAxisRatio);
         if(_loc5_)
         {
            §§goto(addr48);
         }
         §§goto(addr56);
      }
   }
}

