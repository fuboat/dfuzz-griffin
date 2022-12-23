WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    nullif((select student_id2 from students)
        ,
      subq_0.c2) as c1, 
    subq_0.c3 as c2, 
    subq_0.c3 as c3, 
    subq_0.c1 as c4, 
    subq_0.c2 as c5, 
    subq_0.c2 as c6, 
    subq_0.c2 as c7
  from 
    (select  
          ref_1.student_id3 as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id3 as c2, 
          ref_1.student_id2 as c3
        from 
          students as ref_0
            left join students as ref_1
            on (ref_0.student_id is not NULL)
        where (null XOR
-- 2037770478
 (select xxxxxxxx from students3)
              ) 
          or (EXISTS (
            select  
                ref_0.student_id3 as c0, 
                ref_0.student_id as c1
              from 
                students3 as ref_2
              where ref_2.ttt *
-- 1120048829
 ref_2.ttt))) as subq_0
  where subq_0.c2 <
-- 6939507
 case when coalesce(null,
          null) <>
-- 1472713773
 subq_0.c1 then case when (subq_0.c2 is not NULL) 
          and (subq_0.c3 <=
-- 1884167637
 subq_0.c3) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when (subq_0.c2 is not NULL) 
          and (subq_0.c3 <=
-- 1884167637
 subq_0.c3) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      )
select  
    ADDTIME
-- 207621703
(
      ref_8.xxxxxxxx,
      ref_8.xxxxxxxx) as c0, 
    ref_12.student_id2 as c1, 
    subq_2.c0 as c2, 
    ref_6.ttt as c3, 
    ref_7.c5 as c4, 
    58 as c5, 
    (select ttt from students3)
       as c6, 
    (select student_id2 from students)
       as c7, 
    ref_4.xxxxxxxx as c8
  from 
    students as ref_3
        inner join students3 as ref_4
              right join students3 as ref_5
              on (ref_4.student_id4 <
-- 6939507
 ref_4.xxxxxxxx)
            right join students3 as ref_6
                left join jennifer_0 as ref_7
                  inner join students3 as ref_8
                  on (ref_7.c4 = ref_8.student_id4 )
                on (ref_6.student_id4 <>
-- 1176911340
 ref_8.ttt)
              left join jennifer_0 as ref_9
              on ((1<>1))
            on (ref_4.ttt OR
-- 1112720090
 ref_5.xxxxxxxx)
          right join jennifer_0 as ref_10
            inner join students3 as ref_11
            on (ref_11.ttt <>
-- 1967681095
 ref_11.xxxxxxxx)
          on (((ref_6.ttt /
-- 1626276121
 (select xxxxxxxx from students3)
                    ) 
                or (ref_5.ttt LIKE
-- 1812282134
 ref_8.ttt)) 
              or ((5 XOR
-- 716334471
 ref_5.ttt) 
                or (ref_6.xxxxxxxx MOD
-- 1857756970
 ref_8.xxxxxxxx)))
        on ((select student_id4 from students3)
               is NULL)
      inner join students as ref_12
                inner join jennifer_0 as ref_13
                on (ref_13.c3 *
-- 168002245
 (select ttt from students3)
                      )
              left join students3 as ref_14
              on (ref_14.xxxxxxxx &&
-- 1255179497
 ref_14.ttt)
            right join students3 as ref_15
            on ((ref_15.ttt &&
-- 959997301
 ref_13.c5) 
                and (ref_15.ttt %
-- 608413784
 ref_15.xxxxxxxx))
          right join (select  
                ref_16.xxxxxxxx as c0, 
                ref_16.xxxxxxxx as c1
              from 
                students3 as ref_16
              where ref_16.ttt &
-- 939819582
 ref_16.ttt) as subq_1
          on (ref_15.xxxxxxxx = subq_1.c0 )
        left join (select  
              ref_19.student_id4 as c0, 
              ref_17.student_id4 as c1
            from 
              students3 as ref_17
                inner join students3 as ref_18
                  left join students3 as ref_19
                  on (ref_18.xxxxxxxx <
-- 654887343
 ref_19.student_id4)
                on (ref_17.student_id4 is not NULL)
            where ref_18.xxxxxxxx <=
-- 620145550
 ref_19.ttt) as subq_2
        on (ref_12.student_id3 = subq_2.c0 )
      on (ref_5.student_id4 = ref_12.student_id )
  where (EXISTS (
      select  
          ref_3.student_id2 as c0
        from 
          students3 as ref_20
              left join students3 as ref_21
              on (ref_20.ttt = ref_21.ttt )
            left join students3 as ref_22
              inner join jennifer_0 as ref_23
              on (ref_5.xxxxxxxx &
-- 855636226
 ref_6.ttt)
            on (ref_23.c5 is NULL)
        where ref_15.xxxxxxxx is NULL)) 
    and (VALUES
-- 1612071710
(
        ref_15.ttt) >=
-- 624549797
 ref_10.c1)
