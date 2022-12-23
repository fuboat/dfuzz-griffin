WITH 
jennifer_0 AS (select  
    subq_0.c6 as c0, 
    subq_0.c4 as c1, 
    subq_0.c5 as c2, 
    57 as c3, 
    subq_0.c9 as c4
  from 
    (select  
          ref_0.student_id as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id3 as c2, 
          ref_0.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id3 as c6, 
          ref_1.student_id2 as c7, 
          ref_1.student_id2 as c8, 
          ref_0.student_id as c9
        from 
          students as ref_0
            left join students as ref_1
            on (ref_0.student_id3 = ref_1.student_id )
        where ((select ttt from students3)
               <
-- 680466996
 ref_1.student_id2) 
          or (ref_0.student_id3 is not NULL)) as subq_0
  where (subq_0.c7 %
-- 137806862
 INSTR
-- 878777377
(
        coalesce(null,
          (select xxxxxxxx from students3)
            ),
        subq_0.c9)) 
    or (subq_0.c7 >=
-- 1266235189
 sign
-- 1805104510
(
        coalesce((select ttt from students3)
            ,
          null))))
select  
    case when (select ttt from students3)
           <
-- 680466996
 atan2
-- 406185994
(
          ref_4.xxxxxxxx,
          ref_4.ttt) then ref_6.student_id2 else ref_6.student_id2 end
       as c0, 
    ref_9.student_id as c1
  from 
    (select  
            ref_2.student_id2 as c0, 
            ref_2.student_id2 as c1
          from 
            students as ref_2
          where (1<>1)) as subq_1
      inner join (select  
                41 as c0, 
                ref_3.student_id as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id as c3, 
                ref_3.student_id2 as c4, 
                ref_3.student_id as c5, 
                ref_3.student_id as c6, 
                ref_3.student_id as c7, 
                ref_3.student_id as c8
              from 
                students as ref_3
              where ref_3.student_id2 is NULL) as subq_2
          left join students3 as ref_4
            right join jennifer_0 as ref_5
            on (ref_5.c1 |
-- 2032894977
 ref_4.ttt)
          on (subq_2.c6 = ref_5.c0 )
        left join students as ref_6
            inner join jennifer_0 as ref_7
            on ((select xxxxxxxx from students3)
                   ||
-- 1615935710
 (select xxxxxxxx from students3)
                  )
          inner join students as ref_8
              right join students as ref_9
              on ((select ttt from students3)
                     &
-- 1374344043
 null)
            left join jennifer_0 as ref_10
            on (ref_10.c1 is NULL)
          on (((1<>1)) 
              or (((select ttt from students3)
                     *
-- 2040332871
 (select ttt from students3)
                    ) 
                and (ref_7.c1 is NULL)))
        on (ref_4.ttt XOR
-- 1376035217
 ref_4.xxxxxxxx)
      on (null ^
-- 1026413173
 ref_4.xxxxxxxx)
  where (ref_4.ttt &&
-- 402724286
 ref_4.xxxxxxxx) 
    or (ref_9.student_id AND
-- 1545032460
 VALUES
-- 420544861
(
        ref_7.c2))
