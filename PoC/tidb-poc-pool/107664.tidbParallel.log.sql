WITH 
jennifer_0 AS (select  
    nullif(subq_0.c6,
      (select student_id4 from students3)
        ) as c0
  from 
    (select  
          ref_2.student_id as c0, 
          20 as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id2 as c3, 
          ref_3.xxxxxxxx as c4, 
          ref_4.student_id2 as c5, 
          ref_5.student_id2 as c6
        from 
          students as ref_0
            left join students as ref_1
              left join students as ref_2
                  inner join students3 as ref_3
                  on ((select xxxxxxxx from students3)
                         !=
-- 249499286
 ref_2.student_id)
                inner join students as ref_4
                  inner join students as ref_5
                  on (ref_4.student_id = ref_5.student_id )
                on (ref_2.student_id2 AND
-- 947253929
 ref_3.xxxxxxxx)
              on (ref_2.student_id is NULL)
            on (ref_3.xxxxxxxx %
-- 327350406
 ref_3.xxxxxxxx)
        where ref_0.student_id3 <=
-- 557465977
 ref_4.student_id3) as subq_0
  where subq_0.c5 &
-- 494194636
 nullif(case when null MOD
-- 771701365
 case when null <=
-- 404319061
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      null))
select  
    ref_11.ttt as c0, 
    ref_11.xxxxxxxx as c1
  from 
    students3 as ref_6
              inner join students3 as ref_7
              on (ref_7.ttt <>
-- 1194147127
 ref_7.xxxxxxxx)
            right join students as ref_8
            on (ref_6.student_id4 = ref_8.student_id )
          inner join (select  
                ref_9.xxxxxxxx as c0, 
                ref_9.ttt as c1, 
                ref_9.ttt as c2
              from 
                students3 as ref_9
              where (EXISTS (
                  select  
                      ref_9.xxxxxxxx as c0, 
                      ref_9.student_id4 as c1, 
                      ref_9.student_id4 as c2
                    from 
                      students3 as ref_10
                    where ref_10.student_id4 <>
-- 944614558
 ref_9.xxxxxxxx)) 
                and (ref_9.ttt >=
-- 1839218782
 ref_9.ttt)) as subq_1
          on (ref_8.student_id ^
-- 1208767794
 ref_7.ttt)
        left join students3 as ref_11
            inner join students3 as ref_12
            on (ref_11.student_id4 &
-- 1378008842
 ref_12.xxxxxxxx)
          inner join students as ref_13
            inner join students as ref_14
            on ((1<>1))
          on (ref_11.xxxxxxxx OR
-- 559401230
 ref_11.xxxxxxxx)
        on (ref_7.xxxxxxxx >
-- 817051984
 ref_12.ttt)
      left join students3 as ref_15
      on (ref_11.xxxxxxxx <=
-- 595716848
 subq_1.c0)
  where (VALUES
-- 140966949
(
        ref_6.student_id4) is NULL) 
    or (subq_1.c1 AND
-- 71165681
 ref_14.student_id2)
