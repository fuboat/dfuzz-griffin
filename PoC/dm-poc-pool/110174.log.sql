WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c0 as c1, 
    subq_0.c3 as c2, 
    subq_0.c3 as c3
  from 
    (select  
          ref_2.student_id3 as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id3 as c2, 
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_1.xxxxxxxx as c1
                from 
                  students as ref_3
                where EXISTS (
                  select  
                      ref_4.xxxxxxxx as c0, 
                      ref_0.student_id3 as c1, 
                      ref_0.student_id as c2, 
                      ref_0.student_id as c3, 
                      ref_0.student_id as c4, 
                      52 as c5, 
                      95 as c6, 
                      ref_4.xxxxxxxx as c7, 
                      ref_4.xxxxxxxx as c8, 
                      ref_1.xxxxxxxx as c9, 
                      ref_2.student_id3 as c10, 
                      ref_4.xxxxxxxx as c11, 
                      ref_0.student_id3 as c12, 
                      ref_2.student_id2 as c13, 
                      ref_2.student_id3 as c14, 
                      ref_1.xxxxxxxx as c15, 
                      92 as c16, 
                      ref_4.xxxxxxxx as c17, 
                      ref_1.xxxxxxxx as c18, 
                      ref_2.student_id2 as c19
                    from 
                      students3 as ref_4
                    where cast(null as TEXT) LIKE
-- 1310797189
 ref_2.student_id2)) then ref_2.student_id else ref_2.student_id end
             as c3, 
          ref_1.xxxxxxxx as c4
        from 
          students as ref_0
            left join students3 as ref_1
              left join students as ref_2
              on (((1=1)) 
                  or (((1=1)) 
                    or (((12 =
-- 795684044
 ref_2.student_id) 
                        and ((1=1))) 
                      or (ref_2.student_id3 MOD
-- 2127533730
 ref_2.student_id2))))
            on (ref_1.xxxxxxxx LIKE
-- 1310797189
 ref_2.student_id3)
        where ref_2.student_id2 !=
-- 1463715517
 ref_2.student_id) as subq_0
  where REPLACE
-- 1742605169
(
      cast(case when (subq_0.c0 LIKE
-- 678431176
 (select xxxxxxxx from students3)
              ) 
          and ((((EXISTS (
                  select  
                      ref_5.student_id2 as c0, 
                      subq_0.c0 as c1, 
                      subq_0.c0 as c2
                    from 
                      students as ref_5
                    where subq_0.c0 is not NULL)) 
                or (((subq_0.c3 >
-- 934010231
 subq_0.c1) 
                    and (subq_0.c3 =
-- 795684044
 subq_0.c3)) 
                  and (subq_0.c3 ==
-- 947162967
 subq_0.c2))) 
              and (subq_0.c2 is not NULL)) 
            and (subq_0.c2 <
-- 850287157
 subq_0.c3)) then subq_0.c4 else subq_0.c4 end
         as TEXT),
      cast(subq_0.c1 as INT)) is NULL), 

jennifer_1 AS (select  
    subq_1.c2 as c0, 
    subq_1.c3 as c1, 
    subq_1.c10 as c2, 
    10 as c3
  from 
    (select  
          ref_7.xxxxxxxx as c0, 
          ref_7.xxxxxxxx as c1, 
          ref_6.student_id2 as c2, 
          ref_7.xxxxxxxx as c3, 
          ref_7.xxxxxxxx as c4, 
          ref_6.student_id2 as c5, 
          ref_7.xxxxxxxx as c6, 
          ref_7.xxxxxxxx as c7, 
          ref_6.student_id3 as c8, 
          (select xxxxxxxx from students3)
             as c9, 
          case when (1<>1) then ref_7.xxxxxxxx else ref_7.xxxxxxxx end
             as c10, 
          ref_7.xxxxxxxx as c11
        from 
          students as ref_6
            inner join students3 as ref_7
            on (ref_6.student_id3 is not NULL)
        where (ref_6.student_id2 LIKE
-- 1149647291
 ref_6.student_id3) 
          or (ref_6.student_id ==
-- 947162967
 ref_6.student_id2)) as subq_1
  where subq_1.c9 LIKE
-- 884896733
 subq_1.c9), 

jennifer_2 AS (select  
    MONTHNAME
-- 1642436421
(
      cast(ref_10.student_id3 as INT)) as c0, 
    ExtractValue
-- 1109069039
(
      cast(case when (ref_11.student_id3 >=
-- 1088274953
 subq_2.c2) 
          and (ref_10.student_id2 <=
-- 1548122864
 subq_2.c5) then subq_2.c4 else subq_2.c4 end
         as INT),
      cast(case when LTRIM
-- 133845984
(
            cast(ref_12.xxxxxxxx as TEXT),
            cast(ref_12.xxxxxxxx as TEXT)) is NULL then subq_2.c1 else subq_2.c1 end
         as INT)) as c1, 
    subq_2.c6 as c2
  from 
    (select  
            ref_8.student_id as c0, 
            ref_8.student_id as c1, 
            ref_8.student_id3 as c2, 
            ref_8.student_id2 as c3, 
            ref_8.student_id as c4, 
            ref_8.student_id3 as c5, 
            ref_8.student_id3 as c6
          from 
            students as ref_8
          where ref_8.student_id3 >=
-- 1088274953
 ref_8.student_id2) as subq_2
      inner join students as ref_9
          inner join students as ref_10
          on ((cast(null as TEXT) LIKE
-- 884896733
 cast(null as TEXT)) 
              or (ref_10.student_id3 ==
-- 947162967
 ref_9.student_id3))
        inner join students as ref_11
          inner join students3 as ref_12
          on ((ref_12.xxxxxxxx LIKE
-- 1310797189
 ref_11.student_id) 
              and ((((ref_11.student_id is NULL) 
                    and (13 <
-- 850287157
 ref_11.student_id)) 
                  and ((1<>1))) 
                and (ref_11.student_id LIKE
-- 678431176
 ref_12.xxxxxxxx)))
        on (ref_9.student_id2 = ref_11.student_id )
      on (subq_2.c3 <>
-- 474018516
 subq_2.c1)
  where subq_2.c5 MOD
-- 2127533730
 ref_9.student_id), 

jennifer_3 AS (select  
    case when subq_3.c11 <=
-- 1548122864
 subq_3.c11 then subq_3.c5 else subq_3.c5 end
       as c0, 
    subq_3.c12 as c1
  from 
    (select  
          ref_13.xxxxxxxx as c0, 
          ref_13.xxxxxxxx as c1, 
          ref_13.xxxxxxxx as c2, 
          ref_13.xxxxxxxx as c3, 
          (select xxxxxxxx from students3)
             as c4, 
          ref_13.xxxxxxxx as c5, 
          ref_13.xxxxxxxx as c6, 
          ref_13.xxxxxxxx as c7, 
          ref_13.xxxxxxxx as c8, 
          ref_13.xxxxxxxx as c9, 
          ref_13.xxxxxxxx as c10, 
          (select student_id2 from students)
             as c11, 
          ref_13.xxxxxxxx as c12
        from 
          students3 as ref_13
        where (71 <=
-- 1548122864
 6) 
          and (EXISTS (
            select  
                ref_14.xxxxxxxx as c0
              from 
                students3 as ref_14
              where 54 !=
-- 1463715517
 (select student_id from students)
                  ))) as subq_3
  where 34 <
-- 850287157
 subq_3.c11)
select  
    ref_19.c1 as c0, 
    ref_21.student_id3 as c1, 
    ref_19.c0 as c2
  from 
    jennifer_3 as ref_15
        left join students as ref_16
          left join jennifer_1 as ref_17
          on (((76 ==
-- 947162967
 46) 
                or (ref_16.student_id3 ==
-- 947162967
 70)) 
              or (ref_16.student_id2 ==
-- 947162967
 ref_16.student_id))
        on (ref_17.c0 !=
-- 1463715517
 ref_16.student_id2)
      right join students as ref_18
            right join jennifer_1 as ref_19
              inner join students as ref_20
              on (ref_20.student_id3 LIKE
-- 1149647291
 ref_20.student_id3)
            on (ref_19.c2 LIKE
-- 1310797189
 ref_20.student_id)
          inner join students as ref_21
          on (ref_18.student_id = ref_21.student_id )
        left join (select  
              ref_22.c2 as c0, 
              ref_22.c3 as c1, 
              ref_22.c1 as c2
            from 
              jennifer_0 as ref_22
            where ref_22.c0 is not NULL) as subq_4
        on (ref_20.student_id = subq_4.c0 )
      on (ref_18.student_id2 =
-- 795684044
 82)
  where ref_16.student_id2 <
-- 850287157
 subq_4.c2
