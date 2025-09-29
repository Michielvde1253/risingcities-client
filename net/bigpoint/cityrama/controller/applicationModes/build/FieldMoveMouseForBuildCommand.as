package net.bigpoint.cityrama.controller.applicationModes.build
{
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.FieldBuildProxy;
   import net.bigpoint.cityrama.model.streetBuilding.StreetBuildProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FieldMoveMouseForBuildCommand extends SimpleCommand
   {
      public function FieldMoveMouseForBuildCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 1502
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
      
      private function setTo(param1:StreetBuildProxy, param2:FieldBuildProxy, param3:Number, param4:Number, param5:Boolean) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(_loc7_ || Boolean(param2))
         {
            §§push(param1.isStartSet);
            if(!_loc6_)
            {
               §§goto(addr142);
            }
            if(§§pop())
            {
               if(!(_loc6_ && Boolean(param1)))
               {
                  param1.setTo(new Cuboid(param3,param4,1,1,1,1));
                  if(_loc7_ || Boolean(this))
                  {
                  }
                  §§goto(addr142);
               }
               else
               {
                  addr71:
                  param1.setTo(null);
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     addr81:
                     if(param1.getNumStreetsToBuild() > 0)
                     {
                        if(_loc7_ || Boolean(param2))
                        {
                        }
                        addr101:
                        §§push(param2.planeObjectToAdd);
                        if(_loc7_ || Boolean(param3))
                        {
                           §§pop().container.visible = false;
                           addr110:
                           if(_loc6_)
                           {
                           }
                        }
                        else
                        {
                           addr132:
                           §§pop().presentation.visible = true;
                           if(_loc7_)
                           {
                              §§push(param2.planeObjectToAdd);
                           }
                        }
                        §§goto(addr142);
                     }
                     else
                     {
                        §§push(param2.planeObjectToAdd);
                        if(!(_loc6_ && Boolean(param3)))
                        {
                           §§goto(addr132);
                        }
                     }
                     §§pop().container.visible = true;
                     §§goto(addr142);
                  }
               }
               §§push(param2.planeObjectToAdd);
               if(_loc7_)
               {
                  §§pop().presentation.visible = false;
                  if(!_loc6_)
                  {
                     §§goto(addr101);
                  }
                  §§goto(addr142);
               }
               §§goto(addr110);
            }
            else
            {
               param1.clearTemporary();
               if(!_loc6_)
               {
                  §§goto(addr71);
               }
            }
            addr142:
            if(§§pop())
            {
               if(!(_loc6_ && Boolean(param2)))
               {
                  §§push(param5);
               }
            }
            return;
         }
         §§goto(addr81);
      }
   }
}

