package net.bigpoint.cityrama.controller.server.messages
{
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.vo.PlayfieldItemCreateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClientMessagePlayfieldItemCreateCommand extends SimpleCommand
   {
      private static const PERMISSION:String = "_PERMISSION";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         PERMISSION = "_PERMISSION";
      }
      
      public function ClientMessagePlayfieldItemCreateCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc6_:* = null;
         var _loc2_:ServerCommunicationProxy = ServerCommunicationProxy(facade.retrieveProxy(ServerCommunicationProxy.NAME));
         var _loc3_:PlayfieldItemCreateVo = param1.getBody() as PlayfieldItemCreateVo;
         if(_loc8_)
         {
            if(_loc3_ == null)
            {
               if(_loc9_ && Boolean(_loc2_))
               {
               }
            }
            var _loc4_:BillboardObjectVo = _loc3_.billboardObjectVo;
            var _loc5_:Object = new Object();
            if(_loc8_)
            {
               §§push(_loc3_.billboardObjectVo is DecorationFieldObjectVo);
               if(_loc8_)
               {
                  if(§§pop())
                  {
                     if(_loc8_)
                     {
                        _loc5_.cdi = _loc4_.configPlayfieldItemVo.id;
                        if(_loc8_)
                        {
                           §§push(ServerMessageConstants.PLAYFIELD_DECORATION_CREATE);
                           if(_loc8_)
                           {
                              §§push(§§pop());
                              if(_loc8_ || Boolean(this))
                              {
                                 _loc6_ = §§pop();
                                 if(!_loc8_)
                                 {
                                    addr99:
                                    §§push(ServerMessageConstants.PLAYFIELD_BUILDING_CREATE);
                                    if(_loc9_ && Boolean(this))
                                    {
                                    }
                                 }
                              }
                              §§push(§§pop());
                              if(!(_loc9_ && Boolean(param1)))
                              {
                                 _loc6_ = §§pop();
                                 if(_loc9_ && Boolean(_loc3_))
                                 {
                                 }
                                 addr131:
                                 _loc5_.y = _loc4_.matrix3dCoordinates.y;
                                 if(_loc9_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                           }
                           addr154:
                           _loc6_ = §§pop();
                        }
                        addr148:
                        §§push(_loc6_);
                        if(_loc8_)
                        {
                           §§push(§§pop() + PERMISSION);
                        }
                        §§goto(addr154);
                     }
                     var _loc7_:MessageVo = _loc2_.createMessage(_loc5_,_loc6_);
                     §§goto(addr155);
                  }
                  else
                  {
                     _loc5_.cbi = _loc4_.configPlayfieldItemVo.id;
                     if(_loc8_)
                     {
                        §§goto(addr99);
                     }
                  }
                  _loc5_.x = _loc4_.matrix3dCoordinates.x;
                  if(!_loc9_)
                  {
                     §§goto(addr131);
                  }
               }
               §§goto(addr145);
            }
            addr145:
            if(§§pop())
            {
               if(!_loc9_)
               {
                  §§goto(addr148);
               }
            }
            addr155:
            if(_loc8_ || Boolean(_loc3_))
            {
               _loc2_.sendMessage(_loc7_);
               if(_loc8_)
               {
               }
               §§goto(addr187);
            }
            _loc4_.informationFloaterPhase = _loc4_.configPlayfieldItemVo.constructionPhases[0];
            addr187:
            return;
            §§push(_loc3_.buyPermission);
         }
      }
   }
}

