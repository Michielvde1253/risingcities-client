package net.bigpoint.cityrama.model.featureScreens.vo
{
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   
   public class BigFeatureScreenVO
   {
      private var _texts:Vector.<String>;
      
      private var _popuptitle:String;
      
      private var _titles:Vector.<String>;
      
      private var _dynaLibName:String;
      
      private var _dynaMCName:String;
      
      private var _popupflavour:String;
      
      private var _layerStyleName:String = "";
      
      public function BigFeatureScreenVO()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      public function get texts() : Vector.<String>
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.validate();
         }
         return this._texts;
      }
      
      private function validate() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._texts == null);
            if(!(_loc1_ && _loc1_))
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  if(!§§pop())
                  {
                     addr106:
                     if(_loc2_ || _loc1_)
                     {
                        §§pop();
                        addr155:
                        if(_loc2_)
                        {
                           §§push(this._dynaLibName);
                           if(!_loc1_)
                           {
                              §§push(null);
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc2_)
                                 {
                                 }
                              }
                              addr121:
                              §§push(§§pop() == §§pop());
                              if(!(_loc1_ && _loc1_))
                              {
                                 addr137:
                                 if(!§§pop())
                                 {
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr152);
                           }
                           addr150:
                           addr152:
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                              }
                           }
                           return;
                           §§push(§§pop() == null);
                        }
                        §§push(§§findproperty(RamaCityError));
                        §§push("Invalid Object please set it all! ");
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§push(§§pop() + this._texts);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(" ");
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    §§push(this._dynaLibName);
                                    if(!(_loc1_ && Boolean(this)))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!_loc1_)
                                       {
                                          §§push(" ");
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr228);
                                       }
                                       §§goto(addr220);
                                    }
                                    addr217:
                                    §§push(§§pop() + §§pop());
                                    if(!_loc1_)
                                    {
                                       addr220:
                                       §§push(" ");
                                       if(!(_loc1_ && Boolean(this)))
                                       {
                                          addr228:
                                          §§push(§§pop() + §§pop());
                                          if(_loc1_)
                                          {
                                          }
                                          §§goto(addr256);
                                       }
                                       addr256:
                                       §§goto(addr255);
                                    }
                                 }
                              }
                              §§push(§§pop() + §§pop());
                              if(_loc2_)
                              {
                                 §§push(this._dynaMCName);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§goto(addr217);
                                 }
                                 addr266:
                                 §§goto(addr228);
                                 §§push(§§pop() + §§pop());
                              }
                           }
                           §§push(this._popuptitle);
                           if(_loc2_ || _loc1_)
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc2_ || Boolean(this))
                              {
                                 addr255:
                                 §§push(§§pop() + " ");
                                 if(_loc2_ || _loc1_)
                                 {
                                 }
                                 throw new §§pop().RamaCityError(§§pop());
                              }
                              §§goto(addr228);
                           }
                        }
                        §§goto(addr266);
                        §§push(this._popupflavour);
                     }
                     §§pop();
                     if(_loc1_)
                     {
                     }
                     §§goto(addr155);
                  }
                  §§push(§§pop());
                  if(!(_loc1_ && Boolean(this)))
                  {
                     if(!§§pop())
                     {
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc2_ || _loc2_)
                           {
                              §§push(this._dynaMCName);
                              if(_loc2_)
                              {
                                 §§push(null);
                                 if(_loc2_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc1_)
                                    {
                                    }
                                    §§goto(addr152);
                                 }
                                 §§goto(addr121);
                              }
                              §§goto(addr150);
                           }
                           addr148:
                           §§goto(addr150);
                           §§push(this._popupflavour);
                        }
                        §§goto(addr106);
                     }
                     §§push(§§pop());
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr137);
                  }
               }
               if(!§§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr106);
                  }
                  §§goto(addr121);
               }
               §§goto(addr137);
            }
            §§pop();
            if(_loc2_ || _loc2_)
            {
               §§goto(addr148);
            }
            §§goto(addr155);
         }
         §§push(this._popuptitle);
         if(!(_loc1_ && _loc1_))
         {
            §§push(null);
            if(_loc2_)
            {
               §§goto(addr121);
            }
         }
         §§goto(addr150);
      }
      
      public function get titles() : Vector.<String>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._titles == null)
            {
               if(_loc1_)
               {
               }
            }
            §§goto(addr28);
         }
         this._titles = new Vector.<String>();
         addr28:
         return this._titles;
      }
      
      public function set titles(param1:Vector.<String>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._titles = param1;
         }
      }
      
      public function set texts(param1:Vector.<String>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._texts = param1;
         }
      }
      
      public function get dynaLibName() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.validate();
         }
         return this._dynaLibName;
      }
      
      public function get dynaMCName() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.validate();
         }
         return this._dynaMCName;
      }
      
      public function set dynaLibName(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._dynaLibName = param1;
         }
      }
      
      public function set dynaMCName(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._dynaMCName = param1;
         }
      }
      
      public function get popuptitle() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.validate();
         }
         return this._popuptitle;
      }
      
      public function set popuptitle(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._popuptitle = param1;
         }
      }
      
      public function get popupflavour() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.validate();
         }
         return this._popupflavour;
      }
      
      public function set popupflavour(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._popupflavour = param1;
         }
      }
      
      public function get layerStyleName() : String
      {
         return this._layerStyleName;
      }
      
      public function set layerStyleName(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._layerStyleName = param1;
         }
      }
   }
}

