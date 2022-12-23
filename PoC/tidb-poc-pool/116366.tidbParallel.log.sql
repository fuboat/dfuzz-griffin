select  
  ref_5.student_id as c0, 
  case when (select xxxxxxxx from students3)
         AND
-- 1842734373
 LOG
-- 411782340
(
        subq_0.c8,
        (select xxxxxxxx from students3)
          ) then subq_0.c2 else subq_0.c2 end
     as c1, 
  case when (select xxxxxxxx from students3)
         *
-- 637945550
 CHAR
-- 210158967
(
        nullif((select xxxxxxxx from students3)
            ,
          case when ((((null ||
-- 481651341
 null) 
                    or ((select xxxxxxxx from students3)
                         =
-- 865640296
 subq_0.c16)) 
                  and ((1=1))) 
                and (subq_0.c1 ||
-- 722480751
 null)) 
              and ((subq_0.c1 is not NULL) 
                or (EXISTS (
                  select  
                      ref_5.student_id2 as c0, 
                      (select student_id4 from students3)
                         as c1, 
                      subq_0.c1 as c2, 
                      ref_5.student_id2 as c3, 
                      ref_6.student_id2 as c4, 
                      ref_5.student_id as c5, 
                      ref_5.student_id as c6, 
                      subq_0.c19 as c7, 
                      subq_0.c5 as c8, 
                      subq_1.c1 as c9
                    from 
                      students as ref_6
                    where subq_0.c5 /
-- 1585584545
 (select xxxxxxxx from students3)
                        ))) then null else null end
            ),
        case when subq_0.c19 is NULL then case when (select xxxxxxxx from students3)
                 ||
-- 1516260054
 (select xxxxxxxx from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when (select xxxxxxxx from students3)
                 ||
-- 1516260054
 (select xxxxxxxx from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          ) then subq_0.c4 else subq_0.c4 end
     as c2
from 
  (select  
          ref_1.student_id as c0, 
          ref_2.student_id2 as c1, 
          ref_1.student_id3 as c2, 
          (select student_id3 from students)
             as c3, 
          ref_0.student_id as c4, 
          ref_2.student_id2 as c5, 
          ref_1.student_id2 as c6, 
          ref_2.student_id3 as c7, 
          ref_0.student_id2 as c8, 
          ref_1.student_id2 as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id as c11, 
          ref_2.student_id as c12, 
          ref_1.student_id as c13, 
          ref_0.student_id3 as c14, 
          ref_1.student_id2 as c15, 
          ref_2.student_id as c16, 
          (select student_id2 from students)
             as c17, 
          ref_2.student_id3 as c18, 
          ref_2.student_id as c19, 
          ref_0.student_id3 as c20
        from 
          students as ref_0
            left join students as ref_1
              right join students as ref_2
              on (null OR
-- 1575655191
 (select xxxxxxxx from students3)
                    )
            on ((select xxxxxxxx from students3)
                   &&
-- 957893884
 (select ttt from students3)
                  )
        where ((1=1)) 
          and (ref_0.student_id3 is NULL)) as subq_0
    right join (select  
            ref_4.student_id2 as c0, 
            ref_3.student_id4 as c1
          from 
            students3 as ref_3
              inner join students as ref_4
              on ((ref_3.xxxxxxxx is not NULL) 
                  and (ref_3.ttt is not NULL))
          where (ref_3.ttt ||
-- 863855284
 (select ttt from students3)
                ) 
            or ((ref_4.student_id =
-- 1827462271
 ref_3.ttt) 
              or (((1=1)) 
                or ((1=1))))) as subq_1
      inner join students as ref_5
      on ((null %
-- 1170388403
 ref_5.student_id2) 
          and ((select ttt from students3)
               &&
-- 1653005979
 (select ttt from students3)
              ))
    on ((select xxxxxxxx from students3)
           XOR
-- 287581221
 subq_0.c0)
where (TIMESTAMP
-- 1030431801
(
      null,
      JSON_MERGE
-- 354496593
(
        subq_0.c12,
        VALUES
-- 1357953447
(
          ref_5.student_id))) LIKE
-- 1519235462
 QUOTE
-- 1908575765
(
      ref_5.student_id)) 
  or ((ref_5.student_id2 XOR
-- 404765852
 (select xxxxxxxx from students3)
        ) 
    and (((select xxxxxxxx from students3)
           =
-- 1340051498
 (select xxxxxxxx from students3)
          ) 
      and (((select ttt from students3)
             ||
-- 863855284
 case when null ^
-- 177645073
 null then null else null end
            ) 
        or (32 >=
-- 778070285
 ref_5.student_id2))))