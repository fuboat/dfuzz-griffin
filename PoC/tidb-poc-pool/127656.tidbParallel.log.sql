WITH 
jennifer_0 AS (select  
    subq_2.c0 as c0, 
    35 as c1, 
    case when subq_2.c1 ^
-- 1272796157
 case when (1<>1) then (select ttt from students3)
             else (select ttt from students3)
             end
           then subq_0.c0 else subq_0.c0 end
       as c2, 
    coalesce(35,
      47) as c3, 
    subq_2.c2 as c4, 
    41 as c5, 
    subq_2.c0 as c6, 
    (select student_id2 from students)
       as c7, 
    subq_1.c1 as c8, 
    coalesce(subq_2.c0,
      subq_2.c2) as c9
  from 
    (select  
              ref_0.student_id2 as c0
            from 
              students as ref_0
                  right join students3 as ref_1
                  on (93 ||
-- 1747844822
 ref_0.student_id2)
                right join students3 as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id4 = ref_3.student_id )
                on (((1=1)) 
                    and (((ref_3.student_id >
-- 1371499336
 ref_0.student_id3) 
                        and ((1=1))) 
                      and (ref_2.ttt MOD
-- 1780172261
 ref_2.xxxxxxxx)))
            where (ref_1.xxxxxxxx <=
-- 619290071
 ref_2.xxxxxxxx) 
              or (ref_1.ttt >=
-- 1411154259
 ref_2.student_id4)) as subq_0
        inner join (select  
              ref_5.student_id4 as c0, 
              ref_4.student_id4 as c1
            from 
              students3 as ref_4
                right join students3 as ref_5
                on (ref_5.student_id4 >
-- 292218004
 ref_5.xxxxxxxx)
            where ref_4.xxxxxxxx /
-- 1784639529
 (select ttt from students3)
                ) as subq_1
        on ((1=1))
      inner join (select  
            ref_6.student_id4 as c0, 
            ref_6.xxxxxxxx as c1, 
            (select student_id from students)
               as c2
          from 
            students3 as ref_6
          where (select ttt from students3)
               XOR
-- 1541027284
 ref_6.student_id4) as subq_2
      on (subq_0.c0 is NULL)
  where (case when 80 AND
-- 661761152
 null then subq_1.c0 else subq_1.c0 end
         OR
-- 885799631
 nullif(null,
        LOG
-- 978610417
(
          subq_2.c1,
          subq_2.c2))) 
    or ((select ttt from students3)
         *
-- 515530019
 case when ((1=1)) 
          or (subq_2.c2 is NULL) then subq_1.c1 else subq_1.c1 end
        ))
select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2
  from 
    (select  
          ref_7.student_id3 as c0
        from 
          students as ref_7
        where ((select xxxxxxxx from students3)
               LIKE
-- 1841585795
 null) 
          or ((select xxxxxxxx from students3)
               |
-- 2033505236
 (select xxxxxxxx from students3)
              )) as subq_3
  where EXISTS (
    select  
        ref_9.xxxxxxxx as c0, 
        subq_3.c0 as c1, 
        ref_8.student_id4 as c2, 
        ref_8.xxxxxxxx as c3
      from 
        students3 as ref_8
          left join students3 as ref_9
          on (ref_8.ttt ^
-- 553160358
 (select student_id from students)
                )
      where VALUES
-- 588965557
(
          ref_9.student_id4) /
-- 387346491
 ref_9.ttt)
