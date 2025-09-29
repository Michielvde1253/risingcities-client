package as3isolib.display.primitive
{
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   
   public class IsoRectangle extends IsoPolygon
   {
      public function IsoRectangle(param1:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1);
            if(_loc4_)
            {
            }
            §§goto(addr43);
         }
         if(!param1)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr43);
            }
         }
         addr43:
         var _loc2_:*;
         height = _loc2_ = 0;
         §§push(§§findproperty(width));
         §§push(§§findproperty(length));
         §§push(_loc2_);
         if(!(_loc4_ && Boolean(param1)))
         {
            _loc2_ = §§pop();
            §§push(_loc2_);
         }
         §§pop().length = §§pop();
         §§pop().width = _loc2_;
      }
      
      override protected function validateGeometry() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:Pt = null;
         if(!(_loc4_ && Boolean(this)))
         {
            pts = [];
            if(!_loc4_)
            {
               pts.push(new Pt(0,0,0));
               if(!_loc4_)
               {
                  §§push(width > 0);
                  if(_loc5_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                           }
                           addr272:
                           addr273:
                           if(§§pop())
                           {
                              if(!_loc4_)
                              {
                                 addr276:
                                 §§pop();
                                 if(_loc5_ || Boolean(_loc1_))
                                 {
                                    addr284:
                                    §§push(height > 0);
                                    if(_loc5_)
                                    {
                                    }
                                    §§goto(addr331);
                                 }
                                 addr332:
                                 for each(_loc1_ in pts)
                                 {
                                    if(!(_loc4_ && Boolean(_loc1_)))
                                    {
                                       IsoMath.isoToScreen(_loc1_);
                                    }
                                 }
                                 return true;
                                 addr329:
                              }
                           }
                           addr289:
                           if(§§pop())
                           {
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 pts.push(new Pt(0,length,0));
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr329);
                              }
                           }
                           else
                           {
                              addr331:
                              return §§pop();
                              §§push(false);
                           }
                        }
                        addr67:
                        §§push(§§pop());
                        if(_loc5_ || Boolean(this))
                        {
                           if(§§pop())
                           {
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop();
                                 if(_loc5_)
                                 {
                                    §§push(height <= 0);
                                    if(_loc5_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr289);
                                 }
                                 §§goto(addr329);
                              }
                              §§goto(addr276);
                           }
                           if(§§pop())
                           {
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 pts.push(new Pt(width,0,0));
                                 if(!_loc4_)
                                 {
                                    addr113:
                                    pts.push(new Pt(width,length,0));
                                    if(!_loc4_)
                                    {
                                       pts.push(new Pt(0,length,0));
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr332);
                              }
                              addr200:
                              pts.push(new Pt(width,0,0));
                              if(!_loc4_)
                              {
                                 pts.push(new Pt(width,0,height));
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    pts.push(new Pt(0,0,height));
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr232:
                              }
                              else
                              {
                                 §§goto(addr284);
                              }
                              §§goto(addr276);
                           }
                           else
                           {
                              §§push(width > 0);
                              if(!_loc4_)
                              {
                                 addr137:
                                 §§push(§§pop());
                                 if(_loc5_)
                                 {
                                 }
                                 addr169:
                                 if(§§pop())
                                 {
                                    if(_loc5_ || _loc3_)
                                    {
                                       §§pop();
                                       if(_loc5_ || Boolean(_loc2_))
                                       {
                                       }
                                       addr267:
                                       §§push(length > 0);
                                       if(!_loc4_)
                                       {
                                          §§goto(addr272);
                                       }
                                       §§goto(addr276);
                                    }
                                 }
                                 addr197:
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§goto(addr200);
                                    }
                                    else
                                    {
                                       §§goto(addr267);
                                    }
                                 }
                                 else
                                 {
                                    §§push(width <= 0);
                                    if(_loc5_ || Boolean(this))
                                    {
                                       addr243:
                                       §§push(§§pop());
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          addr251:
                                          if(§§pop())
                                          {
                                             if(_loc5_ || Boolean(_loc2_))
                                             {
                                                addr259:
                                                §§pop();
                                                if(_loc5_ || Boolean(_loc1_))
                                                {
                                                   §§goto(addr267);
                                                }
                                                §§goto(addr284);
                                             }
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr272);
                              }
                           }
                           §§goto(addr284);
                        }
                        §§goto(addr273);
                     }
                     if(§§pop())
                     {
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           §§pop();
                           if(_loc5_ || _loc3_)
                           {
                              §§push(length <= 0);
                              if(_loc5_)
                              {
                              }
                              §§goto(addr259);
                           }
                           §§goto(addr232);
                        }
                        §§goto(addr197);
                     }
                     §§push(§§pop());
                     if(_loc5_ || Boolean(this))
                     {
                        §§goto(addr169);
                     }
                     §§goto(addr251);
                  }
                  §§pop();
                  if(!_loc4_)
                  {
                     §§push(length > 0);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§goto(addr67);
                     }
                     §§goto(addr137);
                  }
                  §§goto(addr113);
               }
               pts.push(new Pt(0,length,height));
               if(_loc4_)
               {
               }
               §§goto(addr276);
            }
            §§push(height > 0);
            if(!_loc4_)
            {
               §§goto(addr137);
            }
            §§goto(addr243);
         }
         pts.push(new Pt(0,0,height));
         if(_loc5_ || Boolean(this))
         {
         }
         §§goto(addr276);
      }
      
      override protected function drawGeometry() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.drawGeometry();
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr39);
         }
         geometryPts = [];
         addr39:
      }
   }
}

